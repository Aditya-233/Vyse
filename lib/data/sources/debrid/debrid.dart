import 'package:flutter/foundation.dart';

enum DebridProvider { none, realDebrid, allDebrid, premiumize, debridLink, torbox, torBox }

class Debrid {
  static final active = ValueNotifier<DebridProvider>(DebridProvider.none);
  static DebridProvider get provider => DebridProvider.none;
  static String get name => '';
  static Future<void> initialize() async {}
  static Future<bool> resolve(dynamic a, {dynamic b, dynamic where, int? fileIdx, String? filename, int? season, int? episode, String? episodeTitle}) async => false;
  static Future<dynamic> resolveMagnet(String magnet, {int? fileIdx, String? title, int? season, int? episode, dynamic episodeTitle}) async => null;
  static Map<String, dynamic> syncSnapshot() => const {};
  static Future<void> syncApply(dynamic data, [dynamic rev]) async {}
  static int get syncRevision => 0;
}
