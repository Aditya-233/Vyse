import 'package:flutter/foundation.dart';

class _RoomItem {
  const _RoomItem({this.id = '', this.members = const []});
  final String id;
  final List<dynamic> members;
  bool get iOwn => false;
}

class Rooms {
  static final mine = ValueNotifier<List<_RoomItem>>(const []);
  static Future<void> start() async {}
}
