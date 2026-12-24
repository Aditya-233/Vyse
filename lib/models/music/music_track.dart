import 'package:flutter/foundation.dart';

class MusicTrack {
  const MusicTrack({this.id = '', this.title = '', this.artist = '', this.album = '', this.thumbnail = ''});
  final String id, title, artist, album, thumbnail;
  dynamic noSuchMethod(Invocation i) => null;
}
