class _NoopGate {
  Future<T> run<T>(Future<T> Function() fn) => fn();
  Future<void> wait() async {}
  void note(dynamic a, [dynamic b]) {}
  void blockFor(dynamic a, [dynamic b]) {}
}

final aniListGate = _NoopGate();
void observeAniListHeaders(dynamic headers) {}
