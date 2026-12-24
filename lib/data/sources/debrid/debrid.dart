import 'package:flutter/foundation.dart';

enum DebridProvider { none, realDebrid, allDebrid, premiumize, debridLink, torbox, torBox }

class DebridFile {
  const DebridFile({this.downloadUrl = ''});
  final String downloadUrl;
}

class Debrid {
  static bool get active => false;
  static DebridProvider get provider => DebridProvider.none;
  static String get name => '';
  static Future<void> initialize() async {}
  static Future<DebridFile> resolve(dynamic a, {dynamic b, dynamic where, int? fileIdx, String? filename, int? season, int? episode, String? episodeTitle}) async => const DebridFile();
  static Future<dynamic> resolveMagnet(String magnet, {int? fileIdx, String? title, int? season, int? episode, dynamic episodeTitle}) async => null;
  static Map<String, dynamic> syncSnapshot() => const {};
  static Future<void> syncApply(dynamic data, [dynamic rev]) async {}
  static int get syncRevision => 0;
}
