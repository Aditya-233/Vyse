import 'package:flutter/material.dart';

class FocusableWrapper extends StatelessWidget {
  const FocusableWrapper({
    super.key,
    required this.child,
    this.focusNode,
    this.autofocus = false,
    this.onSelect,
    this.onFocusChange,
    this.onLongPress,
    this.borderRadius,
    this.scale = 1.0,
    this.enableFocusScale = false,
    this.showFocusHighlight = false,
    this.canRequestFocus = true,
  });
  final Widget child;
  final FocusNode? focusNode;
  final bool autofocus, enableFocusScale, showFocusHighlight, canRequestFocus;
  final VoidCallback? onSelect, onLongPress;
  final ValueChanged<bool>? onFocusChange;
  final BorderRadius? borderRadius;
  final double scale;
  @override Widget build(BuildContext context) => child;
}
