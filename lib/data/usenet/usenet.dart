import 'package:flutter/foundation.dart';

enum UsenetBadgeKind { none, available, unavailable, checking }

class Usenet {
  static Future<void> initialize() async {}
  static bool get usable => false;
}

class UsenetFallback {
  static bool get enabled => false;
  static final enabledNotifier = ValueNotifier<bool>(false);
}

class UsenetStartupTrace {
  UsenetStartupTrace([this.label = '']);
  final String label;
  void mark(String step) {}
  void done() {}
}
