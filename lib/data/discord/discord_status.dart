import 'package:flutter/foundation.dart';

class DiscordStatus {
  static final section = ValueNotifier<String>('');
  static final inSettings = ValueNotifier<bool>(false);
  static final video = ValueNotifier<dynamic>(null);
  static Future<void> start() async {}
  static void update([dynamic a]) {}
  static void clear() {}
  static void clearVideo() {}
}
