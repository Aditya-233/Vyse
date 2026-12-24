import 'package:flutter/foundation.dart';

class MusicDownloads {
  static final items = ValueNotifier<List<dynamic>>(const []);
  static void ensureWired() {}
  static bool isDownloaded(String id) => false;
  static dynamic trackOf(dynamic a) => null;
}
