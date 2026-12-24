import 'dart:async';
import 'package:flutter/foundation.dart';

class PartyAlerts {
  static final onOpen = StreamController<dynamic>.broadcast();
  static final roomChatsOpen = ValueNotifier<Set<String>>(const {});
  static Future<void> start() async {}
}
