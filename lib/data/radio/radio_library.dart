import 'package:flutter/foundation.dart';

class RadioLibrary {
  static final favorites = ValueNotifier<List<dynamic>>(const []);
  static final custom = ValueNotifier<List<dynamic>>(const []);
  static final recents = ValueNotifier<List<dynamic>>(const []);
  static Future<void> reload() async {}
  static bool isFavorite(String id) => false;
  static void toggleFavorite(dynamic s) {}
}
