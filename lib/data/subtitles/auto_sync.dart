enum AutoSyncKind { none, subtitles, sound, whisper, fits, done, failed }

class SyncMap {
  const SyncMap();
  static SyncMap simple(dynamic offset) => const SyncMap();
  static SyncMap? from(dynamic a) => null;
  dynamic partAt(dynamic t) => null;
  List<dynamic> get parts => const [];
  Duration delayAt(dynamic t) => Duration.zero;
  dynamic noSuchMethod(Invocation i) => null;
}

class AutoSync {
  static bool get available => false;
  static int get lineCount => 0;
  static int get maxLines => 0;
  static Duration get position => Duration.zero;
  static String get line => '';
  static dynamic get heard => null;
  static String? get file => null;
  static bool get played => false;
}
