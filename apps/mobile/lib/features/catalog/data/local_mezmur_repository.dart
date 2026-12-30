import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';

class MezmurFullBundle {
  final Mezmur mezmur;
  final Category? category;
  final List<MezmurArtist> artists;
  final List<RenditionWithSections> renditions;
  final bool isFavorite;

  MezmurFullBundle({
    required this.mezmur,
    this.category,
    required this.artists,
    required this.renditions,
    required this.isFavorite,
  });
}

class RenditionWithSections {
  final MezmurRendition rendition;
  final List<LyricSection> sections;

  RenditionWithSections({required this.rendition, required this.sections});
}

class LocalMezmurRepository {
  final AppDatabase db;
  static const _uuid = Uuid();

  LocalMezmurRepository(this.db);

  Future<List<Category>> getCategories() => (db.select(
    db.categories,
  )..orderBy([(t) => OrderingTerm.asc(t.displayOrder)])).get();

  Future<List<Language>> getLanguages() => (db.select(
    db.languages,
  )..orderBy([(t) => OrderingTerm.asc(t.displayOrder)])).get();

  Future<List<Mezmur>> getFeaturedMezmurs({int limit = 10}) =>
      (db.select(db.mezmurs)
            ..where((t) => t.isFeatured.equals(true))
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
            ..limit(limit))
          .get();

  Future<List<Mezmur>> getRecentMezmurs({int limit = 15}) =>
      (db.select(db.mezmurs)
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
            ..limit(limit))
          .get();

  Future<List<Mezmur>> getMezmursByCategory(
    String categoryId, {
    String? languageCode,
  }) async {
    if (languageCode == null || languageCode.isEmpty) {
      return (db.select(db.mezmurs)
            ..where((t) => t.categoryId.equals(categoryId))
            ..orderBy([(t) => OrderingTerm.asc(t.primaryTitle)]))
          .get();
    }
    final rows = await db
        .customSelect(
          '''
      SELECT DISTINCT m.* FROM mezmurs m
      INNER JOIN mezmur_renditions r ON r.mezmur_id = m.id
      WHERE m.category_id = ? AND r.language_code = ?
      ORDER BY m.primary_title ASC
      ''',
          variables: [
            Variable.withString(categoryId),
            Variable.withString(languageCode),
          ],
          readsFrom: {db.mezmurs, db.mezmurRenditions},
        )
        .get();
    return rows.map((r) => db.mezmurs.map(r.data)).toList();
  }

  Future<List<Mezmur>> searchOffline({
    required String query,
    String? languageCode,
    String? categoryId,
  }) => db.searchMezmursOffline(
    query: query,
    languageCode: languageCode,
    categoryId: categoryId,
  );

  Future<MezmurFullBundle?> getMezmurDetail(String mezmurId) async {
    final mezmur = await (db.select(
      db.mezmurs,
    )..where((t) => t.id.equals(mezmurId))).getSingleOrNull();
    if (mezmur == null) return null;

    final cat = mezmur.categoryId == null
        ? null
        : await (db.select(
            db.categories,
          )..where((t) => t.id.equals(mezmur.categoryId!))).getSingleOrNull();

    final artists = await (db.select(
      db.mezmurArtists,
    )..where((t) => t.mezmurId.equals(mezmurId))).get();

    final renditionsList = await (db.select(
      db.mezmurRenditions,
    )..where((t) => t.mezmurId.equals(mezmurId))).get();

    final renditions = <RenditionWithSections>[];
    for (final r in renditionsList) {
      final sections =
          await (db.select(db.lyricSections)
                ..where((t) => t.renditionId.equals(r.id))
                ..orderBy([(t) => OrderingTerm.asc(t.displayOrder)]))
              .get();
      renditions.add(RenditionWithSections(rendition: r, sections: sections));
    }

    final fav = await (db.select(
      db.favorites,
    )..where((t) => t.mezmurId.equals(mezmurId))).getSingleOrNull();

    return MezmurFullBundle(
      mezmur: mezmur,
      category: cat,
      artists: artists,
      renditions: renditions,
      isFavorite: fav != null,
    );
  }

  // Favorites (offline-first)
  Future<bool> toggleFavorite(String mezmurId) async {
    final existing = await (db.select(
      db.favorites,
    )..where((t) => t.mezmurId.equals(mezmurId))).getSingleOrNull();
    if (existing != null) {
      await (db.delete(
        db.favorites,
      )..where((t) => t.mezmurId.equals(mezmurId))).go();
      return false;
    } else {
      await db
          .into(db.favorites)
          .insert(FavoritesCompanion(mezmurId: Value(mezmurId)));
      return true;
    }
  }

  Future<List<Mezmur>> getFavoriteMezmurs() async {
    final rows = await db
        .customSelect(
          '''
      SELECT m.* FROM mezmurs m
      INNER JOIN favorites f ON f.mezmur_id = m.id
      ORDER BY f.created_at DESC
      ''',
          readsFrom: {db.mezmurs, db.favorites},
        )
        .get();
    return rows.map((r) => db.mezmurs.map(r.data)).toList();
  }

  // Reading History
  Future<void> recordReadingHistory(String mezmurId) async {
    await db
        .into(db.readingHistory)
        .insertOnConflictUpdate(
          ReadingHistoryCompanion(
            mezmurId: Value(mezmurId),
            lastReadAt: Value(DateTime.now().toUtc()),
          ),
        );
  }

  Future<List<Mezmur>> getRecentlyRead({int limit = 10}) async {
    final rows = await db
        .customSelect(
          '''
      SELECT m.* FROM mezmurs m
      INNER JOIN reading_history h ON h.mezmur_id = m.id
      ORDER BY h.last_read_at DESC
      LIMIT ?
      ''',
          variables: [Variable.withInt(limit)],
          readsFrom: {db.mezmurs, db.readingHistory},
        )
        .get();
    return rows.map((r) => db.mezmurs.map(r.data)).toList();
  }

  Future<void> clearReadingHistory() async {
    await db.delete(db.readingHistory).go();
  }

  // Playlists (offline-first)
  Future<List<Playlist>> getPlaylists() => (db.select(
    db.playlists,
  )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();

  Future<Playlist> createPlaylist(String name, {String? description}) async {
    final id = _uuid.v4();
    await db
        .into(db.playlists)
        .insert(
          PlaylistsCompanion(
            id: Value(id),
            name: Value(name.trim()),
            description: Value(description),
          ),
        );
    return (db.select(db.playlists)..where((t) => t.id.equals(id))).getSingle();
  }

  Future<void> renamePlaylist(String playlistId, String newName) async {
    await (db.update(
      db.playlists,
    )..where((t) => t.id.equals(playlistId))).write(
      PlaylistsCompanion(
        name: Value(newName.trim()),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> deletePlaylist(String playlistId) async {
    await (db.delete(db.playlists)..where((t) => t.id.equals(playlistId))).go();
  }

  Future<List<Mezmur>> getPlaylistMezmurs(String playlistId) async {
    final rows = await db
        .customSelect(
          '''
      SELECT m.* FROM mezmurs m
      INNER JOIN playlist_items pi ON pi.mezmur_id = m.id
      WHERE pi.playlist_id = ?
      ORDER BY pi.position ASC
      ''',
          variables: [Variable.withString(playlistId)],
          readsFrom: {db.mezmurs, db.playlistItems},
        )
        .get();
    return rows.map((r) => db.mezmurs.map(r.data)).toList();
  }

  Future<void> addMezmurToPlaylist(String playlistId, String mezmurId) async {
    final existing =
        await (db.select(db.playlistItems)..where(
              (t) =>
                  t.playlistId.equals(playlistId) & t.mezmurId.equals(mezmurId),
            ))
            .getSingleOrNull();
    if (existing != null) return;

    final current = await (db.select(
      db.playlistItems,
    )..where((t) => t.playlistId.equals(playlistId))).get();
    await db
        .into(db.playlistItems)
        .insert(
          PlaylistItemsCompanion(
            id: Value(_uuid.v4()),
            playlistId: Value(playlistId),
            mezmurId: Value(mezmurId),
            position: Value(current.length),
          ),
        );
  }

  Future<void> removeMezmurFromPlaylist(
    String playlistId,
    String mezmurId,
  ) async {
    await (db.delete(db.playlistItems)..where(
          (t) => t.playlistId.equals(playlistId) & t.mezmurId.equals(mezmurId),
        ))
        .go();
  }

  Future<void> reorderPlaylistItems(
    String playlistId,
    List<String> orderedMezmurIds,
  ) async {
    await db.transaction(() async {
      for (int i = 0; i < orderedMezmurIds.length; i++) {
        await (db.update(db.playlistItems)..where(
              (t) =>
                  t.playlistId.equals(playlistId) &
                  t.mezmurId.equals(orderedMezmurIds[i]),
            ))
            .write(PlaylistItemsCompanion(position: Value(i)));
      }
    });
  }

  // Settings
  Future<String?> getSetting(String key) async {
    final row = await (db.select(
      db.appSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) async {
    await db
        .into(db.appSettings)
        .insertOnConflictUpdate(
          AppSettingsCompanion(key: Value(key), value: Value(value)),
        );
  }

  Future<int> getMezmurCount() async {
    final countExp = db.mezmurs.id.count();
    final query = db.selectOnly(db.mezmurs)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }
}
