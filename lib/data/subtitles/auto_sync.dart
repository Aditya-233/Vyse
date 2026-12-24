const int minLines = 3;

enum AutoSyncKind { none, subtitles, sound, whisper, fits, unclear, done, failed }

class AutoSyncVerdict {
  const AutoSyncVerdict([this.kind = AutoSyncKind.unclear, this.why = '', this.map]);
  final AutoSyncKind kind;
  final String why;
  final SyncMap? map;
}

class SyncMap {
  const SyncMap();
  bool get simple => true;
  (double, double) partAt(dynamic t) => (1.0, 0.0);
  SyncMap from(double from, double speed, double shift) => this;
  List<dynamic> get parts => const [];
  double delayAt(dynamic t) => 0.0;
  dynamic noSuchMethod(Invocation i) => null;
}

class AutoSync {
  AutoSync([dynamic file]);
  static bool get available => false;
  static const int maxLines = 200;
  int get lineCount => 0;
  void position(double secs) {}
  void line(double start, double end) {}
  dynamic get heard => null;
  String? get file => null;
  bool get played => false;
}
