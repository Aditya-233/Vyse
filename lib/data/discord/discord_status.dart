import 'package:flutter/foundation.dart';

class _DiscordVideo {
  void hide([dynamic a]) {}
}

class NowWatching {
  const NowWatching({
    this.title = '',
    this.subtitle = '',
    this.image = '',
    this.start,
    this.end,
    this.season,
    this.episode,
    this.episodeName,
    this.position,
    this.duration,
    this.playing = false,
    this.tv = false,
    this.compact = false,
    this.media,
  });
  final String title, subtitle, image;
  final String? episodeName;
  final int? start, end, season, episode;
  final Duration? position, duration;
  final bool playing, tv, compact;
  final dynamic media;
}

String? discordImage(String? path) => path;

class DiscordStatus {
  static final section = ValueNotifier<String>('');
  static final inSettings = ValueNotifier<bool>(false);
  static final video = _DiscordVideo();
  static Future<void> start() async {}
  static void update([dynamic a]) {}
  static void clear() {}
  static void clearVideo() {}
}
