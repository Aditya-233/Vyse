import 'package:flutter/foundation.dart';

class Torrents {
  static bool get supported => false;
  static final stats = ValueNotifier<dynamic>(null);
  static Future<void> initialize() async {}
  static Future<String?> open(dynamic a, {dynamic b, dynamic c, dynamic d, dynamic e}) async => null;
  static Future<String?> prepare(dynamic a, {dynamic b, dynamic c, dynamic d}) async => null;
  static Future<void> warmUp([dynamic a]) async {}
  static Future<void> release([dynamic a]) async {}
  static void forgetPrepared([dynamic a]) {}
  static Future<dynamic> fileOf(dynamic a) async => null;
  static Future<List<dynamic>> subtitleFiles(dynamic a) async => const [];
  static String? magnet(dynamic a) => null;
  static void downloadDone([dynamic a]) {}
  static Future<void> holdForDownload([dynamic a]) async {}
}
