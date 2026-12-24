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
  });
  final String type, id, name;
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
  });
  final String id, manifestUrl, name, pluginRepo;
  final bool enabled, builtIn, metadata, subtitles, streams, isPlugin;
  final List<AddonCatalog> catalogs;
  final List<String> idPrefixes, types;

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
    this.downloadUrl,
  });
  final Addon addon;
  final String? url, infoHash, externalUrl, filename, plugin, release, bingeGroup, downloadUrl;
  final int? fileIdx, size;
  final int qualityRank;
  final String name, title, description, quality, sourceName;
  final Map<String, String> headers;
  final List<dynamic> subtitles;
  final List<String> sources, trackers;
  final bool isDirect, isTorrent, isUsenet, playable;
  final dynamic torrent, usenet;
  final Map<String, dynamic> behaviorHints;
  bool get isPlayable => playable || (url != null && url!.isNotEmpty);
  String get text => title.isNotEmpty ? title : name;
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
  const SourceSearchFailed([this.message = '']);
  final String message;
  @override
  String toString() => message;
}

class AddonPick {
  const AddonPick({
    this.addon = const Addon(),
    this.stream = const AddonStream(),
    this.target,
    this.url,
    this.headers = const {},
    this.rest = const [],
  });
  final Addon addon;
  final AddonStream stream;
  final AddonTarget? target;
  final String? url;
  final Map<String, String> headers;
  final List<AddonPick> rest;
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
  static Future<AddonPick?> best(AddonTarget t, {dynamic onProgress, dynamic cancel}) async => null;
  static Future<List<AddonStream>> streams(Addon a, AddonTarget t) async => const [];
  static Future<List<dynamic>> subtitles(Addon a, AddonTarget t) async => const [];
  static List<AddonStream> byBest(Iterable<AddonStream> s) => s.toList();
  static Addon? sourceOf(AddonStream s) => s.addon;
  static Future<dynamic> follow(dynamic a, dynamic b) async => null;
  static Future<dynamic> pluginAgain(dynamic a, dynamic b) async => null;
  dynamic noSuchMethod(Invocation i) => null;
}
