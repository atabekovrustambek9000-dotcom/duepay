class TranslationService {
  static final TranslationService _instance = TranslationService._internal();
  factory TranslationService() => _instance;
  TranslationService._internal();

  Map<String, dynamic> _translations = {};
  bool _loaded = false;

  void setTranslations(Map<String, dynamic> data) {
    _translations = data;
    _loaded = true;
  }

  String get(String key) {
    if (!_loaded) return key;

    final parts = key.split('.');
    dynamic value = _translations;

    for (final part in parts) {
      if (value is Map && value.containsKey(part)) {
        value = value[part];
      } else {
        return key;
      }
    }
    return value is String ? value : key;
  }
}
