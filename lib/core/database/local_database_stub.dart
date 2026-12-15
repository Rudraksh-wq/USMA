class LocalDatabase {
  LocalDatabase._();
  static final LocalDatabase instance = LocalDatabase._();

  final Map<String, String> _memory = <String, String>{};

  Future<void> initialize() async {}

  Future<void> putCache(String key, String value) async {
    _memory[key] = value;
  }

  Future<String?> getCache(String key) async => _memory[key];

  Future<void> deleteCache(String key) async => _memory.remove(key);
}
