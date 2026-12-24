import 'dart:async';
import 'package:flutter/foundation.dart';

class DmMessage {
  const DmMessage({this.id = '', this.text = '', this.mine = false, this.sender = '', this.body = ''});
  final String id, text, sender, body;
  final bool mine;
  dynamic noSuchMethod(Invocation i) => null;
}

class Dms {
  static final threads = ValueNotifier<List<dynamic>>(const []);
  static final badge = ValueNotifier<int>(0);
  static final events = StreamController<(String, DmMessage)>.broadcast().stream;
  static Future<void> start() async {}
  static Future<void> openWith(dynamic a) async {}
}
