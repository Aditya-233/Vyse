import 'package:flutter/foundation.dart';

class LanBubbleSync {
  static final LanBubbleSync instance = LanBubbleSync();
  static final active = ValueNotifier<bool>(false);
  static Future<void> initialize([dynamic a]) async {}
  dynamic pendingOffer;
  bool get enabled => false;
  void dismissOffer() {}
  dynamic noSuchMethod(Invocation i) => null;
}
