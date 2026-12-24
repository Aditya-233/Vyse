import 'dart:async';
import 'package:flutter/foundation.dart';

class WatchState {
  const WatchState({
    this.isMusic = false,
    this.media,
    this.season,
    this.episode,
    this.episodeName,
    this.position,
    this.playing = false,
    this.by,
    this.source,
  });
  final bool isMusic, playing;
  final dynamic media, season, episode, episodeName, position, by, source;
  dynamic noSuchMethod(Invocation i) => null;
}

class WatchParty {
  static final state = ValueNotifier<dynamic>(null);
  static final sourcePick = ValueNotifier<dynamic>(null);
  static final p2pReplies = ValueNotifier<Map<String, dynamic>>(const {});
  static final p2pAsks = StreamController<String>.broadcast().stream;
  static final commands = StreamController<dynamic>.broadcast().stream;
  static bool get canCommand => false;
  static bool get canControl => false;
  static bool get host => false;
  static bool get blocking => false;
  static dynamic get hostState => null;
  static dynamic get me => null;
  static Future<void> start() async {}
  static int playerOpen = 0;
  static void wait([dynamic a]) {}
  static void skipWaiting([dynamic a]) {}
  static Map<String, dynamic>? sourceJson([dynamic a]) => null;
  static Future<void> replyP2p(dynamic a, [dynamic b]) async {}
  static void askP2p(dynamic a) {}
  static void command(dynamic a, [dynamic b]) {}
  static void report(dynamic a) {}
}
