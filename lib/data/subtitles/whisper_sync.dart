typedef Span = (double, double);

class WhisperRuntime {
  static bool get available => false;
  static Future<bool> check() async => false;
  static dynamic open() => null;
  static String get status => 'disabled';
}

enum WhisperModel { tiny, base, small }

class WhisperModels {
  static bool get hasAny => false;
  static Future<bool> available([dynamic m]) async => false;
  static dynamic pathFor([dynamic m]) => null;
}

bool whisperOffered() => false;

class WhisperEngine {
  static Future<WhisperEngine?> open([dynamic model, dynamic dir]) async => null;
  Future<List<Span>> transcribe(dynamic a, {dynamic b, dynamic c, dynamic language}) async => const [];
  void close() {}
  void dispose() {}
}

List<Span> spokenLines(dynamic a, [dynamic b]) => const [];
