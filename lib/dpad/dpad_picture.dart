import 'package:flutter/material.dart';

class DpadPicture extends StatelessWidget {
  const DpadPicture({super.key, required this.child});
  final Widget child;
  static final dpad = ValueNotifier<bool>(false);
  static FocusNode? node;
  static void toPicture() {}
  static void toControls() {}
  static void backToPicture() {}
  static void attach(dynamic a) {}
  static void dispose() {}
  static bool menuIs(dynamic a) => false;
  static void toWindowBar() {}
  static FocusNode? windowBar;
  @override Widget build(BuildContext context) => child;
}
