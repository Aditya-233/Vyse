enum UsenetFailureScope { none, provider, indexer, nzb, engine, network, source }

class UsenetEngineError implements Exception {
  const UsenetEngineError([this.message = '', this.scope = UsenetFailureScope.none, this.kind = '']);
  const UsenetEngineError.withKind(this.message, {this.kind = '', this.scope = UsenetFailureScope.none});
  final String message, kind;
  final UsenetFailureScope scope;
  @override String toString() => message;
}

class UsenetSession {
  const UsenetSession({this.id = '', this.url = '', this.subtitles = const [], this.filename = ''});
  final String id, url, filename;
  final List<dynamic> subtitles;
  Future<void> close() async {}
  dynamic noSuchMethod(Invocation i) => null;
}

class UsenetEngine {
  static final UsenetEngine instance = UsenetEngine();
  static bool get supported => false;
  static Future<void> initialize() async {}
  bool get owned => false;
  bool isEngineUrl(String? u) => false;
  Future<void> release([dynamic a]) async {}
  Future<void> prewarm([dynamic a]) async {}
  Future<Map<String, dynamic>?> diagnostics([String? id]) async => null;
  dynamic noSuchMethod(Invocation i) => null;
}
