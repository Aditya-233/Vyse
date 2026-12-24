import 'dart:async';
import 'package:flutter/foundation.dart';

class WatchState {
  const WatchState({this.isMusic = false});
  final bool isMusic;
  dynamic noSuchMethod(Invocation i) => null;
}

class WatchParty {
  static final state = ValueNotifier<dynamic>(null);
  static final sourcePick = ValueNotifier<dynamic>(null);
  static final p2pReplies = ValueNotifier<Map<String, dynamic>>(const {});
  static final p2pAsks = StreamController<dynamic>.broadcast().stream;
  static final commands = StreamController<dynamic>.broadcast().stream;
  static bool get canCommand => false;
  static bool get canControl => false;
  static bool get host => false;
  static bool get blocking => false;
  static dynamic get hostState => null;
  static dynamic get me => null;
  static Future<void> start() async {}
  static bool playerOpen = false;
  static void wait([dynamic a]) {}
  static void skipWaiting([dynamic a]) {}
  static Map<String, dynamic>? sourceJson([dynamic a]) => null;
  static void replyP2p(dynamic a, [dynamic b]) {}
  static void askP2p(dynamic a) {}
  static void command(dynamic a, [dynamic b]) {}
  static void report(dynamic a) {}
}
