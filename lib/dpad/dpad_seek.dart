class DpadSeekKeys {
  DpadSeekKeys({
    this.position,
    this.duration,
    this.stepSeconds = 10,
    this.onChanged,
  });
  final dynamic position, duration, onChanged;
  final int stepSeconds;
  Duration? target;
  void reset() => target = null;
  void dispose() {}
  bool handle(dynamic node, dynamic event) => false;
}
