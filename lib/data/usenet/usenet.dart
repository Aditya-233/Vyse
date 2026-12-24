import 'package:flutter/foundation.dart';

enum UsenetBadgeKind { none, available, unavailable, checking, pending, unknown, failed, ok, cached, expired }

class UsenetBadge {
  const UsenetBadge({this.kind = UsenetBadgeKind.none, this.label = ''});
  final UsenetBadgeKind kind;
  final String label;
}

class Usenet {
  static Future<void> initialize() async {}
  static bool get usable => false;
}

class UsenetFallback {
  static bool get enabled => false;
  static final enabledNotifier = ValueNotifier<bool>(false);
  static bool allow([dynamic a]) => false;
  static dynamic take([dynamic a]) => null;
  int get attempts => 0;
  String? get failureMessage => null;
  bool get failed => false;
  dynamic next([dynamic a]) => null;
  dynamic hand([dynamic a]) => null;
}

class UsenetStartupTrace {
  UsenetStartupTrace([this.label = '']);
  final String label;
  void mark(String step) {}
  void done() {}
}

class UsenetReleases {
  static final changed = ValueNotifier<int>(0);
  static dynamic badgeOf(dynamic a) => UsenetBadgeKind.none;
  static dynamic noSuchMethodStatic() => null;
}

class UsenetSearch {
  static Future<List<dynamic>> search(dynamic a, [dynamic b]) async => const [];
}

class UsenetDiagnostics {
  static void record([dynamic a, dynamic b]) {}
}
