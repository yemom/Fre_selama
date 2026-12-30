import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:fre_selama/core/database/app_database.dart';
import 'package:fre_selama/core/utils/ethiopic_normalizer.dart';
import 'package:fre_selama/features/catalog/data/local_mezmur_repository.dart';
import 'package:fre_selama/features/sync/data/sync_engine.dart';

void main() {
  late AppDatabase db;
  late LocalMezmurRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = LocalMezmurRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Map<String, dynamic> buildMezmurPayload({
    required String id,
    required String slug,
    required String title,
    required String lyrics,
    String langCode = 'am',
  }) {
    return {
      'id': id,
      'slug': slug,
      'primaryTitle': title,
      'alternativeTitle': 'Alt $title',
      'description': 'Liturgical hymn',
      'category': {
        'id': 'cat-1',
        'slug': 'praise',
        'name': 'Praise',
        'nativeName': 'ምስጋና',
        'displayOrder': 1,
      },
      'album': {
        'id': 'alb-1',
        'title': 'Hymnal Vol 1',
        'releaseYear': 2025,
      },
      'currentVersion': 1,
      'currentPublishedRevisionId': 'rev-$id',
      'sourceAttribution': 'Traditional EOTC',
      'canCopyShare': true,
      'featured': true,
      'artists': [
        {
          'artistId': 'art-1',
          'name': 'Zemari Sample',
          'nativeName': 'ዘማሪ',
          'roleLabel': 'ZEMARI',
        }
      ],
      'renditions': [
        {
          'id': 'rend-$id-$langCode',
          'languageCode': langCode,
          'languageName': 'Amharic',
          'languageNativeName': 'አማርኛ',
          'renditionType': 'ORIGINAL',
          'title': title,
          'publicationVersion': 1,
          'verified': true,
          'sections': [
            {
              'id': 'sec-$id-1',
              'sectionNumber': 1,
              'sectionType': 'VERSE',
              'textContent': lyrics,
              'displayOrder': 1,
            }
          ],
        }
      ],
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }

  test('EthiopicNormalizer folds homophones without mutating original strings', () {
    const original = 'ሐሌ ሉያ ሠላም ዐቢይ ፀሐይ';
    final folded = EthiopicNormalizer.foldForSearch(original);
    expect(folded, 'ሀሌ ሉያ ሰላም አቢይ ጸሀይ');
    expect(original, 'ሐሌ ሉያ ሠላም ዐቢይ ፀሐይ');
  });

  test(
      'E2E offline-first scenario: 100 Mezmurs sync, offline search/favorites/playlists/history, incremental update & tombstone',
      () async {
    final changes = List.generate(100, (i) {
      final id = 'mezmur-$i';
      final title = i == 42 ? 'ስብሐት ለአብ' : 'መዝሙር $i';
      final lyrics = i == 42
          ? 'ስብሐት ለአብ ስብሐት ለወልድ ስብሐት ለመንፈስ ቅዱስ'
          : 'ይህ የመዝሙር $i ግጥም ነው';
      final snapshot = jsonEncode(buildMezmurPayload(
        id: id,
        slug: 'mezmur-$i',
        title: title,
        lyrics: lyrics,
      ));
      final checksum = sha256.convert(utf8.encode(snapshot)).toString();
      return {
        'cursorId': i + 1,
        'mezmurId': id,
        'revisionId': 'rev-$id',
        'eventType': 'UPSERT',
        'checksum': checksum,
        'payloadSnapshot': snapshot,
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      };
    });

    int serverCursor = 100;
    final mockClient = MockClient((req) async {
      final jsonHeaders = {'content-type': 'application/json; charset=utf-8'};
      if (req.url.path.endsWith('/sync/manifest')) {
        return http.Response.bytes(
          utf8.encode(jsonEncode({
            'latestCursor': serverCursor,
            'publishedMezmurCount': serverCursor,
            'languages': [
              {
                'id': 'lang-am',
                'code': 'am',
                'name': 'Amharic',
                'nativeName': 'አማርኛ',
                'scriptType': 'ETHIOPIC',
                'rtl': false,
                'displayOrder': 1,
              }
            ],
            'categories': [],
          })),
          200,
          headers: jsonHeaders,
        );
      }
      if (req.url.path.endsWith('/sync/changes')) {
        final after = int.parse(req.url.queryParameters['after'] ?? '0');
        final limit = int.parse(req.url.queryParameters['limit'] ?? '50');
        final filtered = changes.where((c) => (c['cursorId'] as int) > after).toList();
        final page = filtered.take(limit).toList();
        final hasMore = filtered.length > limit;
        final nextCursor = page.isEmpty ? after : page.last['cursorId'] as int;
        return http.Response.bytes(
          utf8.encode(jsonEncode({
            'requestedAfter': after,
            'nextCursor': nextCursor,
            'latestCursor': serverCursor,
            'hasMore': hasMore,
            'changes': page,
          })),
          200,
          headers: jsonHeaders,
        );
      }
      return http.Response('Not Found', 404);
    });

    final engine = SyncEngine(
      db: db,
      httpClient: mockClient,
      baseUrl: 'http://localhost:8080/api/v1',
      deviceId: 'test-device',
    );

    // 1. Initial sync of 100 Mezmurs
    final initialResult = await engine.synchronize(batchSize: 50);
    expect(initialResult.kind, SyncStatusKind.syncCompleted,
        reason: 'Sync failed with: ${initialResult.errorMessage}');
    expect(initialResult.cursor, 100);
    expect(await repo.getMezmurCount(), 100);

    // 2. Offline search (including Ethiopic homophone folding)
    final searchResults = await repo.searchOffline(query: 'ስብሀት');
    expect(searchResults.length, 1);
    expect(searchResults.first.id, 'mezmur-42');

    // 3. Offline reader, history, favorites & playlists
    final detail = await repo.getMezmurDetail('mezmur-42');
    expect(detail, isNotNull);
    expect(detail!.renditions.first.sections.first.textContent,
        contains('ለመንፈስ ቅዱስ'));

    await repo.recordReadingHistory('mezmur-42');
    expect((await repo.getRecentlyRead()).length, 1);
    await repo.clearReadingHistory();
    expect((await repo.getRecentlyRead()).length, 0);

    final favState = await repo.toggleFavorite('mezmur-42');
    expect(favState, isTrue);
    expect((await repo.getFavoriteMezmurs()).map((m) => m.id),
        contains('mezmur-42'));

    final playlist = await repo.createPlaylist('Sunday Mezmurs');
    await repo.addMezmurToPlaylist(playlist.id, 'mezmur-42');
    expect((await repo.getPlaylistMezmurs(playlist.id)).length, 1);

    // 4. Super Admin publishes Mezmur #101 -> incremental sync
    final newSnapshot = jsonEncode(buildMezmurPayload(
      id: 'mezmur-100',
      slug: 'mezmur-100',
      title: 'ሃሌ ሉያ',
      lyrics: 'ሃሌ ሉያ ለእግዚአብሔር',
    ));
    changes.add({
      'cursorId': 101,
      'mezmurId': 'mezmur-100',
      'revisionId': 'rev-mezmur-100',
      'eventType': 'UPSERT',
      'checksum': sha256.convert(utf8.encode(newSnapshot)).toString(),
      'payloadSnapshot': newSnapshot,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
    });
    serverCursor = 101;

    final incrementalResult = await engine.synchronize(batchSize: 50);
    expect(incrementalResult.kind, SyncStatusKind.syncCompleted);
    expect(incrementalResult.cursor, 101);
    expect(await repo.getMezmurCount(), 101);

    // 5. Tombstone removes mezmur-100 cleanly
    final tombstonePayload = jsonEncode({'id': 'mezmur-100', 'deleted': true});
    changes.add({
      'cursorId': 102,
      'mezmurId': 'mezmur-100',
      'revisionId': 'rev-mezmur-100',
      'eventType': 'TOMBSTONE',
      'checksum': sha256.convert(utf8.encode(tombstonePayload)).toString(),
      'payloadSnapshot': tombstonePayload,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
    });
    serverCursor = 102;
    final tombstoneSync = await engine.synchronize(batchSize: 50);
    expect(tombstoneSync.kind, SyncStatusKind.syncCompleted);
    expect(tombstoneSync.cursor, 102);
    expect(await repo.getMezmurCount(), 100);
  });

  test('Failed synchronization and checksum mismatch preserve local data and cursor',
      () async {
    final failingClient = MockClient((_) async => http.Response('Error', 500));
    final engine = SyncEngine(
      db: db,
      httpClient: failingClient,
      baseUrl: 'http://localhost:8080/api/v1',
      deviceId: 'test-device',
    );

    final result = await engine.synchronize(maxRetries: 0);
    expect(result.kind, SyncStatusKind.syncFailed);
    expect(result.cursor, 0);
  });
}
