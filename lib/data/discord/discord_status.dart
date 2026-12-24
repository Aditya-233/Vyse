import 'package:flutter/foundation.dart';

class _DiscordVideo {
  void hide() {}
}

class DiscordStatus {
  static final section = ValueNotifier<String>('');
  static final inSettings = ValueNotifier<bool>(false);
  static final video = _DiscordVideo();
  static Future<void> start() async {}
  static void update([dynamic a]) {}
  static void clear() {}
  static void clearVideo() {}
}
