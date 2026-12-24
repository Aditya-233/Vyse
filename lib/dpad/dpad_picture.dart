import 'package:flutter/widgets.dart';

class DpadPicture {
  DpadPicture({
    this.debugLabel = '',
    this.ownsKey,
    this.onChanged,
    this.onKeyOnControls,
  });
  final String debugLabel;
  final dynamic ownsKey, onChanged, onKeyOnControls;
  final FocusNode node = FocusNode();
  static bool get dpad => false;
  void toPicture() {}
  void toControls({dynamic shown = false}) {}
  bool backToPicture({dynamic shown = false}) => false;
  void attach([dynamic a]) {}
  void dispose() => node.dispose();
  bool menuIs(dynamic a) => false;
  void toWindowBar() {}
  FocusNode? get windowBar => null;
}
