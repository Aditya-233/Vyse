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
  const AutoSync();
  static bool get available => false;
  int get lineCount => 0;
  int get maxLines => 0;
  Duration get position => Duration.zero;
  String get line => '';
  dynamic get heard => null;
  String? get file => null;
  bool get played => false;
}
