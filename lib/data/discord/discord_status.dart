import 'package:flutter/foundation.dart';

class _DiscordVideo {
  void show(dynamic owner, [dynamic now]) {}
  void hide([dynamic a]) {}
}

class NowWatching {
  const NowWatching({
    this.title = '',
    this.year,
    this.subtitle = '',
    this.image,
    this.link,
    this.show = false,
    this.anime = false,
    this.adult = false,
    this.start,
    this.end,
    this.season,
    this.episode,
    this.episodeName,
    this.position,
    this.duration,
    this.playing = false,
    this.paused = false,
    this.watchParty = false,
    this.at,
    this.tv = false,
    this.compact = false,
    this.media,
  });
  final String title, subtitle;
  final String? image, link, episodeName;
  final int? year, start, end, season, episode;
  final Duration? position, duration;
  final DateTime? at;
  final bool playing, paused, watchParty, show, anime, adult, tv, compact;
  final dynamic media;
}

String? discordImage(String? path) => path;

class DiscordStatus {
  static bool get here => false;
  static final section = ValueNotifier<String>('');
  static final inSettings = ValueNotifier<bool>(false);
  static final video = _DiscordVideo();
  static Future<void> start() async {}
  static void update([dynamic a]) {}
  static void clear() {}
  static void clearVideo() {}
}
