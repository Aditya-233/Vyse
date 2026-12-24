import 'package:flutter/foundation.dart';

class MusicLibrary {
  static final liked = ValueNotifier<List<dynamic>>(const []);
  static final playlists = ValueNotifier<List<dynamic>>(const []);
  static final recents = ValueNotifier<List<dynamic>>(const []);
  static const syncSources = <dynamic>[];
  static Future<void> initialize() async {}
  static bool isLiked(String id) => false;
  static void toggleLike(dynamic t) {}
}
