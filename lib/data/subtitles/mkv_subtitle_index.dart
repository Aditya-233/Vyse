class MkvSubtitleTrack {
  const MkvSubtitleTrack({
    this.codec = '',
    this.lang = '',
    this.name = '',
    this.text = false,
    this.forced = false,
    this.hearingImpaired = false,
    this.lines = const [],
  });
  final String codec, lang, name;
  final bool text, forced, hearingImpaired;
  final List<(double, double)> lines;
}

class MkvSubtitleIndex {
  static Future<List<MkvSubtitleTrack>?> read(String url, {Map<String, String>? headers}) async => null;
  static Future<List<dynamic>?> audioTracks(String url, {Map<String, String>? headers}) async => null;
}
