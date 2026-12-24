class SyncMemory {
  static int? get(String key) => null;
  static int? recall(dynamic key, [dynamic extra]) => null;
  static void set(String key, int offsetMs) {}
  static void remember(dynamic key, dynamic offsetMs, [dynamic extra]) {}
  static void forget(dynamic key, [dynamic extra]) {}
  static void clear(String key) {}
}
