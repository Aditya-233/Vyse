import 'package:flutter_cache_manager/flutter_cache_manager.dart';

bool isAppleTV() => false;
bool isAppleTv() => false;
class AppleTv {
  static bool get isTv => false;
  static void install() {}
  static void setMenuToSystem([bool v = true]) {}
  static Future<List<String>> externalPlayers() async => const [];
  static Future<bool> openExternal(dynamic a, [dynamic b]) async => false;
  static Future<void> keepAwake(bool v) async {}
  static Config cacheConfig(String key, {FileService? fileService}) => Config(key, fileService: fileService ?? HttpFileService());
}
