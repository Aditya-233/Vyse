enum AutoSyncKind { none, subtitles, sound, whisper, fits, done, failed }

class SyncMap {
  const SyncMap();
  dynamic noSuchMethod(Invocation i) => null;
}

class AutoSync {
  static bool get available => false;
  static int get lineCount => 0;
}
