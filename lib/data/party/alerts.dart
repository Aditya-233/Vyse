import 'dart:async';
import 'package:flutter/foundation.dart';
export 'party.dart' show PartyMutes;

class ReplyNotice {
  const ReplyNotice({this.id = '', this.text = '', this.message = '', this.kind = '', this.placeId = '', this.placeName = ''});
  final String id, text, message, kind, placeId, placeName;
  dynamic noSuchMethod(Invocation i) => null;
}

class PartyAlerts {
  static void Function(dynamic)? onOpen;
  static int roomChatsOpen = 0;
  static Future<void> start() async {}
}
