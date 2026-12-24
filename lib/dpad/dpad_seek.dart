class DpadSeekKeys {
  DpadSeekKeys({
    this.position,
    this.duration,
    this.stepSeconds,
    this.onChanged,
    this.onSeek,
  });
  final dynamic position, duration, onChanged, onSeek;
  final int Function()? stepSeconds;
  Duration? target;
  void reset() => target = null;
  void dispose() {}
  bool handle(dynamic node, dynamic event) => false;
}
