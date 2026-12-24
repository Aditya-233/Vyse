import 'package:flutter/widgets.dart';
class DpadSeekKeys extends StatelessWidget {
  const DpadSeekKeys({super.key, required this.child, this.onSeek, this.onStep});
  final Widget child;
  final dynamic onSeek, onStep;
  @override Widget build(BuildContext context) => child;
}
