import 'package:flutter/widgets.dart';
import 'dpad_traversal.dart' show DpadRegionNode;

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
  bool menuIs(dynamic a, {dynamic returned}) => false;
  void toWindowBar() {}
  DpadRegionNode? get windowBar => null;
}
