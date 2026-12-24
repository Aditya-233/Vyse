import 'package:flutter/foundation.dart';

class RadioPlayer extends ChangeNotifier {
  static final RadioPlayer instance = RadioPlayer();
  dynamic current;
  bool get playing => false;
  Future<void> play([dynamic s]) async {}
  Future<void> pause() async {}
  Future<void> stop() async {}
  Future<void> toggle() async {}
}
