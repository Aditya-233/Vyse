import 'usenet_engine.dart' show UsenetSession;
export 'usenet.dart' show UsenetFallback, UsenetStartupTrace;

class UsenetPlay {
  static Future<UsenetSession> open(dynamic a, {int? season, int? episode, dynamic allowance, dynamic trace}) async =>
      const UsenetSession();
  static Future<void> release([dynamic a]) async {}
  static void cancelPrefetch([dynamic a]) {}
  static void prefetch(dynamic a, {int? season, int? episode}) {}
  static void played([dynamic a]) {}
  static const permanentKinds = <dynamic>{};
  static bool unplayable(dynamic a, [dynamic b]) => false;
  static dynamic liveFacts([dynamic a, dynamic b]) => null;
  static String? explanation(dynamic e) => null;
  static String shortReason(dynamic e) => '';
}
