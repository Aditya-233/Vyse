bool isTizenTv() => false;

abstract final class TizenTv {
  static bool get isTv => false;
  static int get year => 0;
  static String? get modelName => null;
  static Future<void> init() async {}
}

abstract final class LinuxTv {
  static bool get isTv => false;
  static Future<void> init() async {}
}
