import 'package:flutter/foundation.dart';

class EpisodeNotInTorrent implements Exception {
  const EpisodeNotInTorrent();
}

class Torrents {
  static bool get supported => false;
  static Future<dynamic> stats(String hash) async => null;
  static Future<void> initialize() async {}
  static Future<dynamic> open(dynamic a, {dynamic b, dynamic c, dynamic d, dynamic e, bool ask = false, dynamic trackers, dynamic title, int? fileIdx, String? filename, int? season, int? episode, String? episodeTitle}) async => null;
  static Future<dynamic> prepare(dynamic a, {dynamic b, dynamic c, dynamic d, dynamic trackers, dynamic title, int? fileIdx, String? filename, int? season, int? episode, String? episodeTitle}) async => null;
  static Future<void> warmUp([dynamic a]) async {}
  static Future<void> release([dynamic a]) async {}
  static Future<void> forgetPrepared([dynamic a]) async {}
  static Future<dynamic> fileOf(dynamic a, [dynamic b]) async => null;
  static Future<List<dynamic>> subtitleFiles(dynamic a) async => const [];
  static String magnet(dynamic a, {dynamic trackers, dynamic title}) => '';
  static Future<void> downloadDone([dynamic a]) async {}
  static Future<String> holdForDownload(dynamic a, [dynamic b], {dynamic trackers, dynamic title}) async => '';
}
