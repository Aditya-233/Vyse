import 'package:flutter/foundation.dart';
import '../../models/music/music_track.dart';

enum LoopMode { off, all, one }

class MusicPlayer extends ChangeNotifier {
  static final MusicPlayer instance = MusicPlayer();
  MusicTrack? current;
  bool get playing => false;
  bool get shuffle => false;
  LoopMode get loop => LoopMode.off;
  List<MusicTrack> get queue => const [];
  Future<void> play([dynamic t]) async {}
  Future<void> playQueue(dynamic q, {int index = 0}) async {}
  Future<void> addNext(dynamic t) async {}
  Future<void> addToQueue(dynamic t) async {}
  Future<void> pause() async {}
  Future<void> stop() async {}
  Future<void> toggle() async {}
  Future<void> next() async {}
  Future<void> previous() async {}
}
