/// Lightweight interface localization supporting Amharic, Ge'ez, Tigrinya, Afaan Oromo, and English.
class AppStrings {
  final String languageCode;

  const AppStrings(this.languageCode);

  bool get _isAm => languageCode == 'am' || languageCode == 'gez';
  bool get _isTi => languageCode == 'ti';
  bool get _isOm => languageCode == 'om';

  String get appName => 'ፍሬ ሰላማ ሰ/ት ቤት';
  String get appSubtitle => _isAm
      ? 'የኢትዮጵያ ኦርቶዶክስ ተዋሕዶ መዝሙር ቤተ-መጻሕፍት'
      : _isTi
      ? 'ቤት-መጽሓፍቲ መዝሙር ኦርቶዶክስ ተዋሕዶ'
      : _isOm
      ? 'Kuusaa Faarfannaa Ortodoksii Tawaahidoo'
      : 'Ethiopian Orthodox Tewahedo Mezmur Library';

  String get navHome => _isAm
      ? 'መነሻ'
      : _isTi
      ? 'መበገሲ'
      : _isOm
      ? 'Mana'
      : 'Home';
  String get navCategories => _isAm
      ? 'ምድቦች'
      : _isTi
      ? 'ምድባት'
      : _isOm
      ? 'Ramaddii'
      : 'Categories';
  String get navSearch => _isAm
      ? 'ፈልግ'
      : _isTi
      ? 'ድለይ'
      : _isOm
      ? 'Barbaadi'
      : 'Search';
  String get navFavorites => _isAm
      ? 'ተወዳጆች'
      : _isTi
      ? 'ፍቱዋት'
      : _isOm
      ? 'Jaallatamoo'
      : 'Favorites';
  String get navLibrary => _isAm
      ? 'ማኅደር'
      : _isTi
      ? 'ማኅደር'
      : _isOm
      ? 'Kuusaa'
      : 'Library';

  String get featuredMezmurs => _isAm ? 'ተመራጭ መዝሙሮች' : 'Featured Mezmurs';
  String get recentlyAdded => _isAm ? 'በቅርብ የተጨመሩ' : 'Recently Added';
  String get recentlyRead => _isAm ? 'በቅርብ የተነበቡ' : 'Recently Read';
  String get searchHint => _isAm
      ? 'በርዕስ፣ በግጥም፣ በዘማሪ ወይም በምድብ ይፈልጉ...'
      : 'Search by title, lyrics, zemari, or category...';
  String get offlineAvailable =>
      _isAm ? 'ያለ ኢንተርኔት ዝግጁ ነው' : 'Available offline';
  String get offlineMode => _isAm ? 'ከመስመር ውጭ (Offline)' : 'Offline mode';
  String get syncNow => _isAm ? 'አሁን አዘምን' : 'Sync Now';
  String get settings => _isAm ? 'ቅንብሮች' : 'Settings';
}
