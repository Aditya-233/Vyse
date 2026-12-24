import 'package:flutter/foundation.dart';

class Friends {
  static final list = ValueNotifier<List<dynamic>>(const []);
  static final lists = ValueNotifier<dynamic>(FriendLists.empty);
  static final requests = ValueNotifier<List<dynamic>>(const []);
  static Future<void> start() async {}
}

class FriendLists {
  static const empty = FriendLists();
  const FriendLists();
  static final mine = ValueNotifier<List<dynamic>>(const []);
  static Future<void> start() async {}
}
