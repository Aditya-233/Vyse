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
    this.changes,
    this.timeOf,
    this.remoteWinsFirst = false,
    this.whole = false,
  });
  final String kind;
  final dynamic read, write, revision, onChange, keys, get, set, delete, snapshot, apply, changes, timeOf;
  final bool remoteWinsFirst, whole;
}

class AccountSync {
  static Future<void> initialize(List<SyncSource> sources) async {}
  static Future<void> pushAll() async {}
  static Future<void> pullAll() async {}
}
