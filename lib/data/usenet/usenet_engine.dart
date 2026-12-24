enum UsenetFailureScope { none, provider, indexer, nzb, engine, network }

class UsenetEngineError implements Exception {
  const UsenetEngineError([this.message = '', this.scope = UsenetFailureScope.none]);
  final String message;
  final UsenetFailureScope scope;
  @override String toString() => message;
}

class UsenetSession {
  const UsenetSession({this.url = ''});
  final String url;
  Future<void> close() async {}
  dynamic noSuchMethod(Invocation i) => null;
}

class UsenetEngine {
  static final UsenetEngine instance = UsenetEngine();
  static bool get supported => false;
  static Future<void> initialize() async {}
  dynamic noSuchMethod(Invocation i) => null;
}
