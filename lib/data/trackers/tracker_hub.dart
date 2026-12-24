import 'package:flutter/foundation.dart';
import '../anime/anilist.dart';
import '../catalog/tmdb.dart';

class MediaRef {
  static dynamic playing(Media m, {Anime? anime, int? season, int? episode}) => null;
}

class TrackerHub {
  static final states = ValueNotifier<Map<dynamic, dynamic>>(const {});
  static Future<void> initialize() async {}
  static void myListToggle(Media m) {}
  static void myListRemove(Set<String> keys) {}
  static void historyRemoved(Media m) {}
  static void animeEpisodeFinished(Anime anime, int episode) {}
  static void playerClosed(Object owner) {}
  static void playback(Object owner, dynamic event, {bool? playing, Duration? position, Duration? duration}) {}
  static bool markFilm(Media m, {required bool watched, int? runtime}) => false;
  static List<dynamic> markEpisodes(Media m, List<dynamic> episodes, {required bool watched}) => const [];
}
