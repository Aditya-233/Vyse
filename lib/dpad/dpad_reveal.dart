import 'package:flutter/widgets.dart';
export 'dpad_root.dart' show afterBuild;

class DpadRevealBlock extends StatelessWidget {
  const DpadRevealBlock({
    super.key,
    required this.child,
    this.alignment = 0.0,
    this.duration = Duration.zero,
    this.padding = EdgeInsets.zero,
  });
  final Widget child;
  final double alignment;
  final Duration duration;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) => child;
}

class DpadReveal extends StatelessWidget {
  const DpadReveal({super.key, required this.child});
  final Widget child;
  static const Object startsPageElse = Object();
  @override
  Widget build(BuildContext context) => child;
}
