import 'dart:async';
import 'package:flutter/foundation.dart';
export 'party.dart' show Lounge;

class Lounges {
  static final mine = ValueNotifier<List<dynamic>>(const []);
  static final official = ValueNotifier<List<dynamic>>(const []);
  static final notices = StreamController<dynamic>.broadcast().stream;
  static final openId = ValueNotifier<String?>(null);
  static Future<void> start() async {}
}
