import 'package:flutter/foundation.dart';
class PartyMusic {
  static final active = ValueNotifier<bool>(false);
  static final listening = ValueNotifier<bool>(false);
  static Future<void> start() async {}
}
