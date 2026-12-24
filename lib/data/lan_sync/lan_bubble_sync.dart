import 'package:flutter/foundation.dart';

class LanBubbleSync {
  static final LanBubbleSync instance = LanBubbleSync();
  static final active = ValueNotifier<bool>(false);
  static Future<void> initialize([dynamic a]) async {}
  dynamic pendingOffer;
  final pendingPairOffer = ValueNotifier<dynamic>(null);
  bool get enabled => false;
  void dismissOffer() {}
  bool handleDeepLinkUri(dynamic uri) => false;
  dynamic noSuchMethod(Invocation i) => null;
}

Future<void> showBubbleOfferDialogIfPending(dynamic context, [dynamic a]) async {}
