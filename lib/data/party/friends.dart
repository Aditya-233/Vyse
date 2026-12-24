import 'package:flutter/foundation.dart';

class Friends {
  static final list = ValueNotifier<List<dynamic>>(const []);
  static final requests = ValueNotifier<List<dynamic>>(const []);
  static Future<void> start() async {}
}

class FriendLists {
  static final mine = ValueNotifier<List<dynamic>>(const []);
  static Future<void> start() async {}
}
