// Simple in-memory storage as fallback for SharedPreferences
class SimpleStorage {
  static final Map<String, String> _storage = {};

  static Future<void> setString(String key, String value) async {
    _storage[key] = value;
  }

  static Future<String?> getString(String key) async {
    return _storage[key];
  }

  static Future<void> remove(String key) async {
    _storage.remove(key);
  }
}

