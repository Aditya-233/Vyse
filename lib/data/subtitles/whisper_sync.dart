typedef Span = (double, double);

class WhisperRuntime {
  static bool get available => false;
  static Future<bool> check() async => false;
  static dynamic open() => null;
  static String get status => 'disabled';
}

enum WhisperModel { tiny, base, small, forDevice }

class WhisperModels {
  static final WhisperModels instance = WhisperModels();
  static bool get hasAny => false;
  Future<String?> find() async => null;
  static Future<bool> available([dynamic m]) async => false;
  static dynamic pathFor([dynamic m]) => null;
}

const bool whisperOffered = false;

class WhisperEngine {
  static Future<WhisperEngine?> open([dynamic model, dynamic dir]) async => null;
  Future<List<Span>> transcribe(dynamic a, {dynamic b, dynamic c, dynamic language}) async => const [];
  void close() {}
  void dispose() {}
}

List<Span> spokenLines(dynamic a, [dynamic b]) => const [];
