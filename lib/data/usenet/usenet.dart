import 'package:flutter/foundation.dart';

enum UsenetBadgeKind { none, available, unavailable, checking, pending, unknown, failed, ok, cached, expired, played, pack, other }

class UsenetBadge {
  const UsenetBadge({this.kind = UsenetBadgeKind.none, this.label = '', this.text = ''});
  final UsenetBadgeKind kind;
  final String label, text;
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
  bool get enabledNow => false;
  void opened([dynamic a]) {}
  void recordFailure([dynamic a, dynamic b, dynamic c]) {}
  dynamic next([dynamic a]) => null;
  static dynamic hand([dynamic a, dynamic b]) => null;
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
  static final UsenetSearch instance = UsenetSearch();
  static Future<List<dynamic>> search(dynamic a, [dynamic b]) async => const [];
  List<T> arrange<T>(List<T> items, [dynamic b]) => items;
  static List<UsenetBadge> badgesOf(dynamic a) => const [];
}

class UsenetDiagnostics {
  static final UsenetDiagnostics instance = UsenetDiagnostics();
  Future<void> record([dynamic a, dynamic b]) async {}
}
