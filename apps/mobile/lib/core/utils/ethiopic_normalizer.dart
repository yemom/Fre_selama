/// Ethiopic Unicode normalization & search helper.
///
/// IMPORTANT: Never use this to alter or overwrite stored original lyrics.
/// It is strictly used for search indexing / query matching so users can find
/// Ge'ez, Amharic, and Tigrinya Mezmurs reliably across Unicode normalization
/// forms (NFC) and common Ethiopic homophone families (ሀ/ሐ/ኀ, ሰ/ሠ, አ/ዐ, ጸ/ፀ).
class EthiopicNormalizer {
  EthiopicNormalizer._();

  static const Map<int, int> _homophoneBaseMap = {
    // ሐ/ኀ -> ሀ
    0x1210: 0x1200, // ሐ -> ሀ
    0x1211: 0x1201,
    0x1212: 0x1202,
    0x1213: 0x1203,
    0x1214: 0x1204,
    0x1215: 0x1205,
    0x1216: 0x1206,
    0x1280: 0x1200, // ኀ -> ሀ
    0x1281: 0x1201,
    0x1282: 0x1202,
    0x1283: 0x1203,
    0x1284: 0x1204,
    0x1285: 0x1205,
    0x1286: 0x1206,
    // ሠ -> ሰ
    0x1220: 0x1230,
    0x1221: 0x1231,
    0x1222: 0x1232,
    0x1223: 0x1233,
    0x1224: 0x1234,
    0x1225: 0x1235,
    0x1226: 0x1236,
    // ዐ -> አ
    0x12D0: 0x12A0,
    0x12D1: 0x12A1,
    0x12D2: 0x12A2,
    0x12D3: 0x12A3,
    0x12D4: 0x12A4,
    0x12D5: 0x12A5,
    0x12D6: 0x12A6,
    // ፀ -> ጸ
    0x1340: 0x1338,
    0x1341: 0x1339,
    0x1342: 0x133A,
    0x1343: 0x133B,
    0x1344: 0x133C,
    0x1345: 0x133D,
    0x1346: 0x133E,
  };

  /// Produces a search-folded representation for FTS5 indexing & querying.
  static String foldForSearch(String input) {
    final trimmed = input.trim().toLowerCase();
    if (trimmed.isEmpty) return '';
    final buffer = StringBuffer();
    for (final rune in trimmed.runes) {
      final mapped = _homophoneBaseMap[rune] ?? rune;
      buffer.writeCharCode(mapped);
    }
    return buffer.toString();
  }

  /// Sanitizes user input into a safe FTS5 prefix query.
  static String toFtsQuery(String rawQuery) {
    final folded = foldForSearch(rawQuery);
    final tokens = folded
        .split(RegExp(r'\s+'))
        .map((t) => t.replaceAll(RegExp(r'["*():^]'), ''))
        .where((t) => t.isNotEmpty)
        .toList();
    if (tokens.isEmpty) return '';
    return tokens.map((t) => '"$t"*').join(' AND ');
  }
}
