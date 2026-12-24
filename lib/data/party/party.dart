import 'package:flutter/foundation.dart';

class PartyPresence {
  static Future<void> start() async {}
  static void watching([dynamic a, dynamic b, dynamic c]) {}
  static void stopped([dynamic a]) {}
  static void clear() {}
}

class PartyMutes {
  static final muted = ValueNotifier<Set<String>>(const {});
  static bool isMuted(String id) => false;
  static bool has(String id) => false;
}

class Lounge {
  const Lounge({this.id = '', this.name = ''});
  final String id, name;
}

class RoomMember {
  const RoomMember({this.id = '', this.name = ''});
  final String id, name;
}
