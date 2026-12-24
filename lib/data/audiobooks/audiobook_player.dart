import 'package:flutter/foundation.dart';

class AudiobookPlayer extends ChangeNotifier {
  static final AudiobookPlayer instance = AudiobookPlayer();
  dynamic current;
  bool get playing => false;
  Future<void> play([dynamic a]) async {}
  Future<void> pause() async {}
  Future<void> stop() async {}
  Future<void> toggle() async {}
}
