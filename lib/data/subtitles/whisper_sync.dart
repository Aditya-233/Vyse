class WhisperRuntime {
  static bool get available => false;
  static Future<bool> check() async => false;
  static dynamic open() => null;
  static String get status => 'disabled';
}

class Span {
  const Span([this.start = Duration.zero, this.end = Duration.zero, this.text = '']);
  final Duration start, end;
  final String text;
}

class WhisperEngine {
  Future<List<Span>> transcribe(dynamic a) async => const [];
  void close() {}
  void dispose() {}
}

List<Span> spokenLines(dynamic a, [dynamic b]) => const [];
