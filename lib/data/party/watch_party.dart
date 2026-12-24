import 'dart:async';
import 'package:flutter/foundation.dart';

class WatchCommand {
  const WatchCommand({this.action = '', this.position, this.by = '', this.byName = ''});
  final String action, by, byName;
  final double? position;
}

class WatchState {
  const WatchState({
    this.isMusic = false,
    this.media,
    this.season,
    this.episode,
    this.episodeName,
    this.position,
    this.playing = false,
    this.rate = 1.0,
    this.subtitle,
    this.subDelay = 0.0,
    this.audio,
    this.by,
    this.source,
    this.sources,
    this.server,
    this.link,
  });
  final bool isMusic, playing;
  final double rate, subDelay;
  final dynamic media, season, episode, episodeName, position, by, source, subtitle, audio, sources, server, link;
  dynamic noSuchMethod(Invocation i) => null;
}

class WatchParty {
  static final state = ValueNotifier<dynamic>(null);
  static dynamic sourcePick(dynamic s) => null;
  static final p2pReplies = ValueNotifier<Map<String, dynamic>>(const {});
  static final p2pAsks = StreamController<String>.broadcast().stream;
  static final commands = StreamController<WatchCommand>.broadcast().stream;
  static bool get canCommand => false;
  static bool get canControl => false;
  static Future<void> host(dynamic media, {int? season, int? episode, String? episodeName, dynamic position}) async {}
  static List<String> blocking() => const [];
  static dynamic get hostState => null;
  static dynamic get me => null;
  static Future<void> start() async {}
  static int playerOpen = 0;
  static void wait([dynamic a]) {}
  static void skipWaiting([dynamic a]) {}
  static Map<String, dynamic>? sourceJson([dynamic a]) => null;
  static Future<void> replyP2p(dynamic a, [dynamic b]) async {}
  static void askP2p(dynamic a) {}
  static Future<void> command(String action, {double? position}) async {}
  static void report(dynamic a) {}
}
