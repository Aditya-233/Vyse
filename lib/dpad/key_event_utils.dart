import 'package:flutter/services.dart';

extension DpadKeyExt on LogicalKeyboardKey {
  bool get isBackKey =>
      this == LogicalKeyboardKey.escape ||
      this == LogicalKeyboardKey.goBack ||
      this == LogicalKeyboardKey.browserBack;
}
