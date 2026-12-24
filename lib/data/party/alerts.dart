import 'dart:async';
import 'package:flutter/foundation.dart';

class ReplyNotice {
  const ReplyNotice({this.id = '', this.text = ''});
  final String id, text;
  dynamic noSuchMethod(Invocation i) => null;
}

class PartyAlerts {
  static final onOpen = StreamController<dynamic>.broadcast();
  static final roomChatsOpen = ValueNotifier<Set<String>>(const {});
  static Future<void> start() async {}
}
