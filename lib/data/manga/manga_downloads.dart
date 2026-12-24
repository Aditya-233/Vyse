class MangaSeriesSummary {
  const MangaSeriesSummary({this.id = '', this.title = '', this.coverNormal, this.type = ''});
  final String id, title, type;
  final String? coverNormal;
  dynamic noSuchMethod(Invocation i) => null;
}

MangaSeriesSummary seriesOf(dynamic items) => const MangaSeriesSummary();
List<MangaSeriesSummary> savedSeries([dynamic a]) => const [];
dynamic chapterOf(dynamic a, [dynamic b]) => null;
void openReader(dynamic context, dynamic a, [dynamic b]) {}
String siteUA = '';

class SitePictures {
  static Map<String, String> pictureHeaders(dynamic a) => const {};
}
