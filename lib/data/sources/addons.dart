import 'package:flutter/foundation.dart';
import '../anime/anilist.dart';
import '../catalog/tmdb.dart';

enum AddonHealth { unknown, ok, unreachable }

class AddonCatalog {
  const AddonCatalog({
    this.type = '',
    this.id = '',
    this.name = '',
    this.genres = const [],
    this.extra = const [],
    this.genreRequired = false,
    this.board = '',
    this.browsable = false,
    this.search = false,
    this.skip = false,
    this.isAdult = false,
  });
  final String type, id, name, board;
  final bool genreRequired, browsable, search, skip, isAdult;
  final List<String> genres;
  final List<dynamic> extra;
  dynamic noSuchMethod(Invocation i) => null;
}

class Addon {
  const Addon({
    this.id = '',
    this.manifestUrl = '',
    this.name = '',
    this.enabled = false,
    this.builtIn = false,
    this.metadata = false,
    this.subtitles = false,
    this.streams = false,
    this.catalogs = const [],
    this.idPrefixes = const [],
    this.types = const [],
    this.isPlugin = false,
    this.pluginRepo = '',
    this.plugins = const [],
    this.streamTypes = const [],
    this.logo,
    this.isAdult = false,
  });
  final String id, manifestUrl, name, pluginRepo;
  final String? logo;
  final bool enabled, builtIn, metadata, subtitles, streams, isPlugin, isAdult;
  final List<AddonCatalog> catalogs;
  final List<String> idPrefixes, types, streamTypes;
  final List<dynamic> plugins;
  bool catalogOn(dynamic c) => false;

  static const knaben = Addon(manifestUrl: 'builtin://knaben', name: 'Knaben', builtIn: true);
  static const tmdb = Addon(manifestUrl: 'builtin://tmdb', name: 'TMDB', builtIn: true, enabled: true, metadata: true);
  static const usenet = Addon(manifestUrl: 'builtin://usenet', name: 'Usenet', builtIn: true);
  static const builtIns = [tmdb, knaben, usenet];
  static String catalogKey(AddonCatalog c) => '${c.type}/${c.id}';
  dynamic noSuchMethod(Invocation i) => null;
}

class AddonVideoRef {
  const AddonVideoRef({this.id = '', this.title = '', this.season = 0, this.episode = 0});
  final String id, title;
  final int season, episode;
  dynamic noSuchMethod(Invocation i) => null;
}

class AddonTarget {
  const AddonTarget({
    this.type = 'movie',
    this.id = '',
    this.media,
    this.anime,
    this.season,
    this.episode,
    this.imdbId,
    this.title = '',
    this.year,
  });
  final String type, id, title;
  final Media? media;
  final Anime? anime;
  final int? season, episode, year;
  final String? imdbId;
  bool matchesStream(dynamic s) => true;
  static bool typeMatches(String mediaType, {bool anime = false, List<String> streamTypes = const []}) => true;
  bool typeOk(dynamic a) => true;
  Addon? get inlineFrom => null;
  bool get inline => false;
  dynamic noSuchMethod(Invocation i) => null;
}

class AddonStream {
  const AddonStream({
    this.addon = const Addon(),
    this.url,
    this.infoHash,
    this.fileIdx,
    this.name = '',
    this.title = '',
    this.description = '',
    this.quality = '',
    this.headers = const {},
    this.size,
    this.subtitles = const [],
    this.externalUrl,
    this.isDirect = true,
    this.isTorrent = false,
    this.isUsenet = false,
    this.sourceName = '',
    this.behaviorHints = const {},
    this.torrent,
    this.usenet,
    this.playable = false,
    this.filename,
    this.sources = const [],
    this.trackers = const [],
    this.plugin,
    this.release,
    this.qualityRank = 0,
    this.bingeGroup,
    this.downloadUrl = '',
    this.source = '',
    this.notice,
    this.external = false,
    this.badges = const [],
    this.isCam = false,
    this.languages = const [],
    this.seeders = 0,
    this.sizeBytes = 0,
    this.audio = '',
    this.channels = '',
    this.findHere = false,
    this.bucket = '',
    this.nzbUrl,
    this.rank = 0,
    this.hls = false,
    this.hdr = '',
    this.sizeLabel = '',
    this.cached = false,
    this.partyKey = '',
  });
  final Addon addon;
  final String? url, infoHash, externalUrl, filename, plugin, release, bingeGroup, notice, nzbUrl;
  final String downloadUrl;
  final int? fileIdx, size;
  final int qualityRank, seeders, sizeBytes, rank;
  final String name, title, description, quality, sourceName, source, audio, channels, bucket, hdr, sizeLabel, partyKey;
  final Map<String, String> headers;
  final List<dynamic> subtitles, badges;
  final List<String> sources, trackers, languages;
  final bool isDirect, isTorrent, isUsenet, playable, external, isCam, findHere, hls, cached;
  final dynamic torrent, usenet;
  final Map<String, dynamic> behaviorHints;
  bool get isPlayable => playable || (url != null && url!.isNotEmpty);
  String get text => title.isNotEmpty ? title : name;
  bool sameAs(AddonStream other) => url == other.url && infoHash == other.infoHash;
  static AddonStream? parse(Addon addon, dynamic j) => null;
  dynamic noSuchMethod(Invocation i) => null;
}

class AutoplayStep {
  const AutoplayStep({this.quality = '', this.audio = '', this.layout = ''});
  final String quality, audio, layout;
  static const qualities = ['4K', '1080p', '720p', 'SD'];
  static const audios = ['Atmos', 'TrueHD', 'DTS-HD', 'Dolby Digital+', 'Dolby Digital', 'DTS', 'AAC'];
  static const layouts = ['7.1', '5.1', '2.0'];
}

class AutoplayOrder {
  static List<AutoplayStep> get steps => const [];
  static List<AddonStream> arrange(Iterable<AddonStream> streams) => streams.toList();
}

class SourceSearchFailed implements Exception {
  const SourceSearchFailed([this.message = '', this.notes = const []]);
  final String message;
  final List<String> notes;
  @override
  String toString() => message;
}

class AddonPick {
  const AddonPick(
    this.stream, [
    this.target,
  ])  : addon = const Addon(),
        url = null,
        headers = const {},
        rest = const [];
  final Addon addon;
  final AddonStream stream;
  final AddonTarget? target;
  final String? url;
  final Map<String, String> headers;
  final List<AddonStream> rest;
  dynamic noSuchMethod(Invocation i) => null;
}

class ReportedBadStreams {
  static String keyOf(AddonStream s) => s.url ?? s.infoHash ?? '';
  static bool isBad(AddonStream s) => false;
  static void report(AddonStream s) {}
  static void clear(AddonStream s) {}
  static bool toggle(AddonStream s) => false;
  static void clearAll() {}
}

class Addons {
  static final list = ValueNotifier<List<Addon>>(const []);
  static final health = ValueNotifier<Map<String, AddonHealth>>(const {});
  static bool get tmdbOn => true;
  static bool get addonsOnly => false;
  static bool get usenetReady => false;
  static bool get usenetOn => false;
  static List<Addon> get streamAddons => const [];
  static List<Addon> get subtitleAddons => const [];
  static List<Addon> get metaAddons => const [];
  static List<Addon> get catalogAddons => const [];
  static void start() {}
  static Future<void> refresh({bool force = false}) async {}
  static String normalize(String input) => input.trim();
  static Future<AddonTarget> target(Media m, {int? season, int? episode, Anime? anime}) async =>
      AddonTarget(type: m.type, id: '${m.id}', media: m, anime: anime, season: season, episode: episode, title: m.title);
  static Future<List<AddonStream>> best(AddonTarget t, {Duration patience = const Duration(seconds: 8), bool Function(AddonStream)? where}) async => const [];
  static Future<({List<AddonStream> streams, int torrents})?> streams(Addon a, AddonTarget t, {void Function(List<AddonStream> soFar)? onSome}) async =>
      (streams: const <AddonStream>[], torrents: 0);
  static Future<List<dynamic>> subtitles(AddonTarget t, {String? filename, int? size}) async => const [];
  static AddonPick? byBest(Iterable<AddonStream> s, [dynamic a]) => s.isEmpty ? null : AddonPick(s.first);
  static Addon? sourceOf(AddonStream s) => s.addon;
  static Future<dynamic> follow(dynamic a, dynamic b, [dynamic c]) async => null;
  static Future<dynamic> pluginAgain(dynamic a, [dynamic b]) async => null;
  dynamic noSuchMethod(Invocation i) => null;
}
