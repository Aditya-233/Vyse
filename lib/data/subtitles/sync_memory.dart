import 'auto_sync.dart' show SyncMap;

class SyncMemoryEntry {
  const SyncMemoryEntry({this.map = const SyncMap(), this.by = ''});
  final SyncMap map;
  final String by;
}

class SyncMemory {
  static SyncMemoryEntry? get(String key) => null;
  static SyncMemoryEntry? recall(dynamic key, [dynamic extra]) => null;
  static void set(String key, dynamic offsetMs) {}
  static void remember(dynamic key, dynamic offsetMs, [dynamic extra]) {}
  static void forget(dynamic key, [dynamic extra]) {}
  static void clear(String key) {}
}
