import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:http/http.dart' as http;

import '../../../core/database/app_database.dart';

enum SyncStatusKind {
  availableOffline,
  offlineMode,
  checkingForUpdates,
  downloadingUpdates,
  syncCompleted,
  syncFailed,
  newContentAvailable,
}

class SyncStatusSnapshot {
  final SyncStatusKind kind;
  final int cursor;
  final DateTime? lastSyncedAt;
  final int downloadedCount;
  final String? errorMessage;

  const SyncStatusSnapshot({
    required this.kind,
    required this.cursor,
    this.lastSyncedAt,
    this.downloadedCount = 0,
    this.errorMessage,
  });

  SyncStatusSnapshot copyWith({
    SyncStatusKind? kind,
    int? cursor,
    DateTime? lastSyncedAt,
    int? downloadedCount,
    String? errorMessage,
  }) {
    return SyncStatusSnapshot(
      kind: kind ?? this.kind,
      cursor: cursor ?? this.cursor,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      downloadedCount: downloadedCount ?? this.downloadedCount,
      errorMessage: errorMessage,
    );
  }
}

/// Cursor-based offline-first synchronization engine.
class SyncEngine {
  final AppDatabase db;
  final http.Client httpClient;
  final String baseUrl;
  final String deviceId;

  SyncEngine({
    required this.db,
    required this.httpClient,
    required this.baseUrl,
    required this.deviceId,
  });

  Future<SyncStateData> getLocalSyncState() async {
    final row = await (db.select(
      db.syncState,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    return row ?? const SyncStateData(id: 1, lastCursor: 0);
  }

  /// Checks whether the server has a cursor ahead of the device's cursor.
  Future<bool> hasNewContent() async {
    final state = await getLocalSyncState();
    final res = await httpClient
        .get(Uri.parse('$baseUrl/sync/manifest'))
        .timeout(const Duration(seconds: 5));
    if (res.statusCode != 200) {
      throw Exception('Manifest check failed (${res.statusCode})');
    }
    final manifest =
        jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    final latestCursor = (manifest['latestCursor'] as num).toInt();
    return latestCursor > state.lastCursor;
  }

  /// Runs full or incremental cursor-based synchronization with retries & transactional commit.
  Future<SyncStatusSnapshot> synchronize({
    int batchSize = 50,
    int maxRetries = 3,
    void Function(SyncStatusSnapshot)? onProgress,
  }) async {
    var localState = await getLocalSyncState();
    int cursor = localState.lastCursor;
    int totalProcessed = 0;

    try {
      onProgress?.call(
        SyncStatusSnapshot(
          kind: SyncStatusKind.checkingForUpdates,
          cursor: cursor,
          lastSyncedAt: localState.lastSyncedAt,
        ),
      );

      final manifest = await _withRetry(
        () => _fetchJson('$baseUrl/sync/manifest'),
        maxRetries: maxRetries,
      );

      // Save languages & categories transactionally
      await db.transaction(() async {
        final langs = (manifest['languages'] as List<dynamic>? ?? []);
        for (final raw in langs) {
          final l = raw as Map<String, dynamic>;
          await db
              .into(db.languages)
              .insertOnConflictUpdate(
                LanguagesCompanion(
                  id: Value(l['id'] as String),
                  code: Value(l['code'] as String),
                  name: Value(l['name'] as String),
                  nativeName: Value(l['nativeName'] as String),
                  scriptType: Value((l['scriptType'] as String?) ?? 'ETHIOPIC'),
                  isRtl: Value((l['rtl'] as bool?) ?? false),
                  displayOrder: Value(
                    (l['displayOrder'] as num?)?.toInt() ?? 0,
                  ),
                ),
              );
        }

        final cats = (manifest['categories'] as List<dynamic>? ?? []);
        for (final raw in cats) {
          final c = raw as Map<String, dynamic>;
          await db
              .into(db.categories)
              .insertOnConflictUpdate(
                CategoriesCompanion(
                  id: Value(c['id'] as String),
                  slug: Value(c['slug'] as String),
                  name: Value(c['name'] as String),
                  nativeName: Value(c['nativeName'] as String),
                  description: Value(c['description'] as String?),
                  parentId: Value(c['parentId'] as String?),
                  displayOrder: Value(
                    (c['displayOrder'] as num?)?.toInt() ?? 0,
                  ),
                ),
              );
        }
      });

      bool hasMore = true;
      while (hasMore) {
        onProgress?.call(
          SyncStatusSnapshot(
            kind: SyncStatusKind.downloadingUpdates,
            cursor: cursor,
            downloadedCount: totalProcessed,
            lastSyncedAt: localState.lastSyncedAt,
          ),
        );

        final changesPage = await _withRetry(
          () => _fetchJson(
            '$baseUrl/sync/changes?after=$cursor&limit=$batchSize',
            headers: {
              'X-Device-Id': deviceId,
              'X-Platform': 'flutter',
              'X-App-Version': '1.0.0',
            },
          ),
          maxRetries: maxRetries,
        );

        final changes = (changesPage['changes'] as List<dynamic>? ?? []);
        hasMore = (changesPage['hasMore'] as bool?) ?? false;
        final nextCursor = (changesPage['nextCursor'] as num).toInt();

        if (changes.isEmpty) {
          break;
        }

        // Apply batch + advance cursor inside ONE atomic SQLite transaction.
        await db.transaction(() async {
          for (final rawEvent in changes) {
            final event = rawEvent as Map<String, dynamic>;
            await _applyChangeEvent(event);
            totalProcessed += 1;
          }
          await db
              .into(db.syncState)
              .insertOnConflictUpdate(
                SyncStateCompanion(
                  id: const Value(1),
                  lastCursor: Value(nextCursor),
                  lastSyncedAt: Value(DateTime.now().toUtc()),
                  statusMessage: const Value('Synchronization completed'),
                ),
              );
        });

        cursor = nextCursor;
        localState = await getLocalSyncState();
      }

      final completed = SyncStatusSnapshot(
        kind: SyncStatusKind.syncCompleted,
        cursor: cursor,
        lastSyncedAt: DateTime.now().toUtc(),
        downloadedCount: totalProcessed,
      );
      onProgress?.call(completed);
      return completed;
    } catch (e) {
      // Never advance cursor or wipe local data on failure.
      final failed = SyncStatusSnapshot(
        kind: SyncStatusKind.syncFailed,
        cursor: cursor,
        lastSyncedAt: localState.lastSyncedAt,
        downloadedCount: totalProcessed,
        errorMessage: e.toString(),
      );
      onProgress?.call(failed);
      return failed;
    }
  }

  Future<void> _applyChangeEvent(Map<String, dynamic> event) async {
    final mezmurId = event['mezmurId'] as String;
    final eventType = event['eventType'] as String;
    final expectedChecksum = event['checksum'] as String;
    final payloadRaw = event['payloadSnapshot'] as String;

    // Validate SHA-256 checksum
    final computed = sha256.convert(utf8.encode(payloadRaw)).toString();
    if (computed != expectedChecksum) {
      throw StateError('Checksum mismatch for mezmur $mezmurId');
    }

    if (eventType == 'TOMBSTONE') {
      await db.customStatement('DELETE FROM mezmur_fts WHERE mezmur_id = ?', [
        mezmurId,
      ]);
      await (db.delete(db.mezmurs)..where((t) => t.id.equals(mezmurId))).go();
      return;
    }

    final payload = jsonDecode(payloadRaw) as Map<String, dynamic>;
    final categoryMap = payload['category'] as Map<String, dynamic>?;
    if (categoryMap != null) {
      await db
          .into(db.categories)
          .insertOnConflictUpdate(
            CategoriesCompanion(
              id: Value(categoryMap['id'] as String),
              slug: Value(categoryMap['slug'] as String),
              name: Value(categoryMap['name'] as String),
              nativeName: Value(categoryMap['nativeName'] as String),
              description: Value(categoryMap['description'] as String?),
              parentId: Value(categoryMap['parentId'] as String?),
              displayOrder: Value(
                (categoryMap['displayOrder'] as num?)?.toInt() ?? 0,
              ),
            ),
          );
    }

    final albumMap = payload['album'] as Map<String, dynamic>?;
    if (albumMap != null) {
      await db
          .into(db.albums)
          .insertOnConflictUpdate(
            AlbumsCompanion(
              id: Value(albumMap['id'] as String),
              title: Value(albumMap['title'] as String),
              description: Value(albumMap['description'] as String?),
              coverImageUrl: Value(albumMap['coverImageUrl'] as String?),
              releaseYear: Value((albumMap['releaseYear'] as num?)?.toInt()),
              artistId: Value(albumMap['artistId'] as String?),
              artistName: Value(albumMap['artistName'] as String?),
            ),
          );
    }

    await db
        .into(db.mezmurs)
        .insertOnConflictUpdate(
          MezmursCompanion(
            id: Value(mezmurId),
            slug: Value(payload['slug'] as String),
            primaryTitle: Value(payload['primaryTitle'] as String),
            alternativeTitle: Value(payload['alternativeTitle'] as String?),
            description: Value(payload['description'] as String?),
            categoryId: Value(categoryMap?['id'] as String?),
            albumId: Value(albumMap?['id'] as String?),
            currentVersion: Value(
              (payload['currentVersion'] as num?)?.toInt() ?? 1,
            ),
            revisionId: Value(payload['currentPublishedRevisionId'] as String?),
            sourceAttribution: Value(payload['sourceAttribution'] as String?),
            copyrightNote: Value(payload['copyrightNote'] as String?),
            canCopyShare: Value((payload['canCopyShare'] as bool?) ?? true),
            isFeatured: Value((payload['featured'] as bool?) ?? false),
            updatedAt: Value(DateTime.parse(payload['updatedAt'] as String)),
          ),
        );

    // Replace artists & renditions idempotently for this mezmur
    await (db.delete(
      db.mezmurArtists,
    )..where((t) => t.mezmurId.equals(mezmurId))).go();
    for (final rawArtist in (payload['artists'] as List<dynamic>? ?? [])) {
      final a = rawArtist as Map<String, dynamic>;
      await db
          .into(db.mezmurArtists)
          .insert(
            MezmurArtistsCompanion(
              mezmurId: Value(mezmurId),
              artistId: Value(a['artistId'] as String),
              artistName: Value(a['name'] as String),
              artistNativeName: Value(a['nativeName'] as String?),
              roleLabel: Value((a['roleLabel'] as String?) ?? 'ZEMARI'),
            ),
          );
    }

    await (db.delete(
      db.mezmurRenditions,
    )..where((t) => t.mezmurId.equals(mezmurId))).go();

    for (final rawRend in (payload['renditions'] as List<dynamic>? ?? [])) {
      final r = rawRend as Map<String, dynamic>;
      final rendId = r['id'] as String;
      await db
          .into(db.mezmurRenditions)
          .insert(
            MezmurRenditionsCompanion(
              id: Value(rendId),
              mezmurId: Value(mezmurId),
              languageCode: Value(r['languageCode'] as String),
              languageName: Value((r['languageName'] as String?) ?? ''),
              languageNativeName: Value(
                (r['languageNativeName'] as String?) ?? '',
              ),
              renditionType: Value(
                (r['renditionType'] as String?) ?? 'ORIGINAL',
              ),
              title: Value(r['title'] as String),
              subtitle: Value(r['subtitle'] as String?),
              publicationVersion: Value(
                (r['publicationVersion'] as num?)?.toInt() ?? 1,
              ),
              isVerified: Value((r['verified'] as bool?) ?? false),
            ),
          );

      for (final rawSec in (r['sections'] as List<dynamic>? ?? [])) {
        final s = rawSec as Map<String, dynamic>;
        await db
            .into(db.lyricSections)
            .insert(
              LyricSectionsCompanion(
                id: Value(s['id'] as String),
                renditionId: Value(rendId),
                sectionNumber: Value((s['sectionNumber'] as num).toInt()),
                sectionType: Value((s['sectionType'] as String?) ?? 'VERSE'),
                textContent: Value(s['textContent'] as String),
                displayOrder: Value((s['displayOrder'] as num).toInt()),
              ),
            );
      }
    }

    await db.rebuildFtsForMezmur(mezmurId);
  }

  Future<Map<String, dynamic>> _fetchJson(
    String url, {
    Map<String, String>? headers,
  }) async {
    final response = await httpClient.get(Uri.parse(url), headers: headers);
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode} for $url');
    }
    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
  }

  Future<T> _withRetry<T>(
    Future<T> Function() action, {
    required int maxRetries,
  }) async {
    final rng = Random();
    for (int attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        return await action();
      } catch (e) {
        if (attempt == maxRetries) rethrow;
        final baseMs = 400 * pow(2, attempt).toInt();
        final jitterMs = rng.nextInt(250);
        await Future<void>.delayed(Duration(milliseconds: baseMs + jitterMs));
      }
    }
    throw StateError('Unreachable retry state');
  }
}
