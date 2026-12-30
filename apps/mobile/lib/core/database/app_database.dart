import 'package:drift/drift.dart';
import '../utils/ethiopic_normalizer.dart';

part 'app_database.g.dart';

class Languages extends Table {
  TextColumn get id => text()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get nativeName => text()();
  TextColumn get scriptType => text().withDefault(const Constant('ETHIOPIC'))();
  BoolColumn get isRtl => boolean().withDefault(const Constant(false))();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text().unique()();
  TextColumn get name => text()();
  TextColumn get nativeName => text()();
  TextColumn get description => text().nullable()();
  TextColumn get parentId => text().nullable()();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class Artists extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get nativeName => text().nullable()();
  TextColumn get biography => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Albums extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get coverImageUrl => text().nullable()();
  IntColumn get releaseYear => integer().nullable()();
  TextColumn get artistId => text().nullable()();
  TextColumn get artistName => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Mezmurs extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text().unique()();
  TextColumn get primaryTitle => text()();
  TextColumn get alternativeTitle => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get categoryId => text().nullable()();
  TextColumn get albumId => text().nullable()();
  IntColumn get currentVersion => integer().withDefault(const Constant(1))();
  TextColumn get revisionId => text().nullable()();
  TextColumn get sourceAttribution => text().nullable()();
  TextColumn get copyrightNote => text().nullable()();
  BoolColumn get canCopyShare => boolean().withDefault(const Constant(true))();
  BoolColumn get isFeatured => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class MezmurArtists extends Table {
  TextColumn get mezmurId =>
      text().references(Mezmurs, #id, onDelete: KeyAction.cascade)();
  TextColumn get artistId => text()();
  TextColumn get artistName => text()();
  TextColumn get artistNativeName => text().nullable()();
  TextColumn get roleLabel => text().withDefault(const Constant('ZEMARI'))();

  @override
  Set<Column> get primaryKey => {mezmurId, artistId};
}

class MezmurRenditions extends Table {
  TextColumn get id => text()();
  TextColumn get mezmurId =>
      text().references(Mezmurs, #id, onDelete: KeyAction.cascade)();
  TextColumn get languageCode => text()();
  TextColumn get languageName => text()();
  TextColumn get languageNativeName => text()();
  TextColumn get renditionType =>
      text().withDefault(const Constant('ORIGINAL'))();
  TextColumn get title => text()();
  TextColumn get subtitle => text().nullable()();
  IntColumn get publicationVersion =>
      integer().withDefault(const Constant(1))();
  BoolColumn get isVerified => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class LyricSections extends Table {
  TextColumn get id => text()();
  TextColumn get renditionId =>
      text().references(MezmurRenditions, #id, onDelete: KeyAction.cascade)();
  IntColumn get sectionNumber => integer()();
  TextColumn get sectionType => text().withDefault(const Constant('VERSE'))();
  TextColumn get textContent => text()();
  IntColumn get displayOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Favorites extends Table {
  TextColumn get mezmurId => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {mezmurId};
}

class Playlists extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class PlaylistItems extends Table {
  TextColumn get id => text()();
  TextColumn get playlistId =>
      text().references(Playlists, #id, onDelete: KeyAction.cascade)();
  TextColumn get mezmurId => text()();
  IntColumn get position => integer()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class ReadingHistory extends Table {
  TextColumn get mezmurId => text()();
  DateTimeColumn get lastReadAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {mezmurId};
}

class SyncState extends Table {
  IntColumn get id => integer()();
  IntColumn get lastCursor => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();
  TextColumn get statusMessage => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

class ContributionOutbox extends Table {
  TextColumn get id => text()();
  TextColumn get mezmurId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get languageCode => text()();
  TextColumn get lyricText => text()();
  TextColumn get sourceInfo => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('PENDING'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Languages,
    Categories,
    Artists,
    Albums,
    Mezmurs,
    MezmurArtists,
    MezmurRenditions,
    LyricSections,
    Favorites,
    Playlists,
    PlaylistItems,
    ReadingHistory,
    SyncState,
    AppSettings,
    ContributionOutbox,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement('''
            CREATE VIRTUAL TABLE IF NOT EXISTS mezmur_fts USING fts5(
              mezmur_id UNINDEXED,
              language_code UNINDEXED,
              title,
              category_name,
              artist_names,
              lyrics_text,
              tokenize = 'unicode61'
            );
          ''');
      await into(syncState).insertOnConflictUpdate(
        const SyncStateCompanion(id: Value(1), lastCursor: Value(0)),
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(albums);
        await m.addColumn(categories, categories.parentId);
        await m.addColumn(mezmurs, mezmurs.alternativeTitle);
        await m.addColumn(mezmurs, mezmurs.description);
        await m.addColumn(mezmurs, mezmurs.albumId);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Rebuilds the FTS5 index entries for a single Mezmur without altering original lyrics.
  Future<void> rebuildFtsForMezmur(String mezmurId) async {
    await customStatement('DELETE FROM mezmur_fts WHERE mezmur_id = ?', [
      mezmurId,
    ]);

    final mezmur = await (select(
      mezmurs,
    )..where((t) => t.id.equals(mezmurId))).getSingleOrNull();
    if (mezmur == null) return;

    String categoryText = '';
    if (mezmur.categoryId != null) {
      final cat = await (select(
        categories,
      )..where((t) => t.id.equals(mezmur.categoryId!))).getSingleOrNull();
      if (cat != null) {
        categoryText = '${cat.name} ${cat.nativeName}';
      }
    }

    final artistsList = await (select(
      mezmurArtists,
    )..where((t) => t.mezmurId.equals(mezmurId))).get();
    final artistText = artistsList
        .map((a) => '${a.artistName} ${a.artistNativeName ?? ''}')
        .join(' ');

    final renditionsList = await (select(
      mezmurRenditions,
    )..where((t) => t.mezmurId.equals(mezmurId))).get();

    for (final r in renditionsList) {
      final sectionsList =
          await (select(lyricSections)
                ..where((t) => t.renditionId.equals(r.id))
                ..orderBy([(t) => OrderingTerm.asc(t.displayOrder)]))
              .get();
      final rawLyrics = sectionsList.map((s) => s.textContent).join('\n');

      // Store both original and homophone-folded text in FTS5 for reliable search
      final titleIndexed =
          '${r.title} ${mezmur.primaryTitle} ${EthiopicNormalizer.foldForSearch(r.title)} ${EthiopicNormalizer.foldForSearch(mezmur.primaryTitle)}';
      final lyricsIndexed =
          '$rawLyrics ${EthiopicNormalizer.foldForSearch(rawLyrics)}';

      await customStatement(
        'INSERT INTO mezmur_fts (mezmur_id, language_code, title, category_name, artist_names, lyrics_text) VALUES (?, ?, ?, ?, ?, ?)',
        [
          mezmurId,
          r.languageCode,
          titleIndexed,
          '$categoryText ${EthiopicNormalizer.foldForSearch(categoryText)}',
          '$artistText ${EthiopicNormalizer.foldForSearch(artistText)}',
          lyricsIndexed,
        ],
      );
    }
  }

  /// Offline FTS5 search across title, lyrics, category, artist, and language.
  Future<List<Mezmur>> searchMezmursOffline({
    required String query,
    String? languageCode,
    String? categoryId,
  }) async {
    final ftsQuery = EthiopicNormalizer.toFtsQuery(query);
    if (ftsQuery.isEmpty) {
      final q = select(mezmurs);
      if (categoryId != null) {
        q.where((t) => t.categoryId.equals(categoryId));
      }
      q.orderBy([(t) => OrderingTerm.asc(t.primaryTitle)]);
      return q.get();
    }

    final buffer = StringBuffer('''
      SELECT DISTINCT m.*
      FROM mezmurs m
      INNER JOIN mezmur_fts f ON f.mezmur_id = m.id
      WHERE mezmur_fts MATCH ?
    ''');
    final variables = <Variable<Object>>[Variable.withString(ftsQuery)];

    if (languageCode != null && languageCode.isNotEmpty) {
      buffer.write(' AND f.language_code = ?');
      variables.add(Variable.withString(languageCode));
    }
    if (categoryId != null && categoryId.isNotEmpty) {
      buffer.write(' AND m.category_id = ?');
      variables.add(Variable.withString(categoryId));
    }
    buffer.write(' ORDER BY rank LIMIT 100');

    final rows = await customSelect(
      buffer.toString(),
      variables: variables,
      readsFrom: {mezmurs},
    ).get();

    return rows.map((row) => mezmurs.map(row.data)).toList();
  }
}
