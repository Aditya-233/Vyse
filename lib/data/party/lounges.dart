import 'package:flutter/foundation.dart';

class Lounges {
  static final mine = ValueNotifier<List<dynamic>>(const []);
  static final official = ValueNotifier<List<dynamic>>(const []);
  static final notices = ValueNotifier<List<dynamic>>(const []);
  static final openId = ValueNotifier<String?>(null);
  static Future<void> start() async {}
}
