import 'package:flutter/material.dart';

abstract final class FocusTheme {
  static Color focusColor(BuildContext context) => Colors.white;
  static Color getFocusBorderColor(BuildContext context) => Colors.white;
  static const double borderWidth = 2.0;
  static const double focusBorderWidth = 2.0;
  static const double defaultBorderRadius = 8.0;
  static const double focusScale = 1.02;
  static const double fullCardFocusScale = 1.03;
  static const double playerControlFocusScale = 1.12;
  static const double scale = 1.05;
  static const EdgeInsets textLinkInset = EdgeInsets.symmetric(horizontal: -5, vertical: -2);
  static const Duration duration = Duration.zero;
}
