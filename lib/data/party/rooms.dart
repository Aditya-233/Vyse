import 'package:flutter/foundation.dart';
export 'party.dart' show RoomMember;

class _RoomItem {
  const _RoomItem({this.id = '', this.members = const []});
  final String id;
  final List<dynamic> members;
  bool get iOwn => false;
}

class Rooms {
  static final mine = ValueNotifier<_RoomItem?>(null);
  static Future<void> start() async {}
}
