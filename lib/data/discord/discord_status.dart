import 'package:flutter/foundation.dart';

class _DiscordVideo {
  void hide() {}
}

class NowWatching {
  const NowWatching({
    this.title = '',
    this.subtitle = '',
    this.image = '',
    this.start,
    this.end,
  });
  final String title, subtitle, image;
  final int? start, end;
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
