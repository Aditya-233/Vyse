import 'package:flutter/foundation.dart';

class PartyPresence {
  static Future<void> start() async {}
  static void watching([dynamic a, dynamic b, dynamic c]) {}
  static void clear() {}
}

class PartyMutes {
  static final muted = ValueNotifier<Set<String>>(const {});
  static bool isMuted(String id) => false;
}
