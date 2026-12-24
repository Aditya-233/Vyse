import 'dart:async';
import 'package:flutter/foundation.dart';
import 'alerts.dart' show ReplyNotice;
export 'party.dart' show Lounge;

class Lounges {
  static final mine = ValueNotifier<List<dynamic>>(const []);
  static final official = ValueNotifier<List<dynamic>>(const []);
  static final notices = StreamController<ReplyNotice>.broadcast().stream;
  static final openId = ValueNotifier<String?>(null);
  static Future<void> start() async {}
}
