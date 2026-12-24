import 'package:flutter/material.dart';

class FocusableWrapper extends StatelessWidget {
  const FocusableWrapper({
    super.key,
    required this.child,
    this.focusNode,
    this.autofocus = false,
    this.autofocusFallback = false,
    this.railEntry = false,
    this.onSelect,
    this.onFocusChange,
    this.onLongPress,
    this.onKeyEvent,
    this.enableLongPress = false,
    this.borderRadius,
    this.matchChildShape = false,
    this.disableScale = false,
    this.focusScale = 1.0,
    this.focusInset = EdgeInsets.zero,
    this.useFocusGlow = false,
    this.focusColor,
    this.focusBorderWidth,
    this.scale = 1.0,
    this.enableFocusScale = false,
    this.showFocusHighlight = false,
    this.canRequestFocus = true,
  });
  final Widget child;
  final FocusNode? focusNode;
  final bool autofocus, autofocusFallback, railEntry, enableLongPress;
  final bool matchChildShape, disableScale, useFocusGlow, enableFocusScale, showFocusHighlight, canRequestFocus;
  final VoidCallback? onSelect, onLongPress;
  final ValueChanged<bool>? onFocusChange;
  final dynamic onKeyEvent;
  final dynamic borderRadius;
  final EdgeInsetsGeometry focusInset;
  final Color? focusColor;
  final double focusScale, scale;
  final double? focusBorderWidth;
  @override Widget build(BuildContext context) => child;
}
