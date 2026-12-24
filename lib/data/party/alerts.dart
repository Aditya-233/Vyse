import 'dart:async';
import 'package:flutter/foundation.dart';
export 'party.dart' show PartyMutes;

class ReplyMessage {
  const ReplyMessage({this.user = '', this.name = '', this.body = ''});
  final String user, name, body;
}

class ReplyNotice {
  const ReplyNotice({this.id = '', this.text = '', this.message = const ReplyMessage(), this.kind = '', this.placeId = '', this.placeName = ''});
  final String id, text, kind, placeId, placeName;
  final ReplyMessage message;
  dynamic noSuchMethod(Invocation i) => null;
}

class PartyAlerts {
  static void Function(dynamic)? onOpen;
  static int roomChatsOpen = 0;
  static Future<void> start() async {}
}
