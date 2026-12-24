import 'dart:async';
import 'package:flutter/foundation.dart';
export 'party.dart' show Lounge;

class ReplyNotice {
  const ReplyNotice({this.id = '', this.text = ''});
  final String id, text;
  dynamic noSuchMethod(Invocation i) => null;
}

class Lounges {
  static final mine = ValueNotifier<List<dynamic>>(const []);
  static final official = ValueNotifier<List<dynamic>>(const []);
  static final notices = StreamController<ReplyNotice>.broadcast().stream;
  static final openId = ValueNotifier<String?>(null);
  static Future<void> start() async {}
}
