class SyncSource {
  const SyncSource({
    required this.kind,
    this.read,
    this.write,
    this.revision,
    this.onChange,
    this.keys,
    this.get,
    this.set,
    this.delete,
    this.snapshot,
    this.apply,
    this.whole = false,
  });
  final String kind;
  final dynamic read, write, revision, onChange, keys, get, set, delete, snapshot, apply;
  final bool whole;
}

class AccountSync {
  static Future<void> initialize(List<SyncSource> sources) async {}
  static Future<void> pushAll() async {}
  static Future<void> pullAll() async {}
}
