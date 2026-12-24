import 'package:flutter/material.dart';
import '../catalog/tmdb.dart';
import '../sources/addons.dart';

class AddonVideo {
  const AddonVideo({this.id = '', this.title = '', this.season = 0, this.episode = 0});
  final String id, title;
  final int season, episode;
  dynamic noSuchMethod(Invocation i) => null;
}

class AddonMeta {
  const AddonMeta({this.id = '', this.type = 'movie', this.name = '', this.videos = const []});
  final String id, type, name;
  final List<AddonVideo> videos;
  dynamic noSuchMethod(Invocation i) => null;
}

class CatalogRef {
  const CatalogRef({
    this.addon = const Addon(),
    this.catalog = const AddonCatalog(),
    this.type = '',
    this.id = '',
    this.name = '',
    this.genre,
    this.search,
  });
  final Addon addon;
  final AddonCatalog catalog;
  final String type, id, name;
  final String? genre, search;
  String get key => '${addon.manifestUrl}:$type:$id';
  String get title => name;
  bool get genreRequired => false;
  dynamic noSuchMethod(Invocation i) => null;
}

abstract final class MetaAddons {
  static List<CatalogRef> get catalogs => const [];
  static List<CatalogRef> get allCatalogs => const [];
  static List<CatalogRef> searchable() => const [];
  static Future<List<Media>> page(CatalogRef ref, {int skip = 0, String? genre, String? search, bool force = false}) async => const [];
  static Future<List<Media>> search(String q, {dynamic a}) async => const [];
  static Future<Media?> meta(dynamic a, [dynamic b, dynamic c]) async => null;
  static Future<Media?> details(dynamic a, [dynamic b, dynamic c]) async => null;
  static Future<String?> logo(dynamic a, [dynamic b]) async => null;
  static String typeLabel(String type) => type;
  static bool isPlaceholderArt(String? url) => url == null || url.isEmpty;
  static String shapeOf(dynamic ref) => 'poster';
  static Future<dynamic> tmdbEpisode(dynamic a, [dynamic b, dynamic c]) async => null;
  static Future<Media?> twin(Media m) async => null;
  static String bare(String id) => id;
  static dynamic partToPlay(dynamic a, [dynamic b]) => null;
  static bool isAnimeOrigin(dynamic a) => false;
}

class StremioLink extends StatelessWidget {
  const StremioLink({super.key});
  static StremioLink? parse(String raw) => null;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class StremioDetail extends StremioLink {
  const StremioDetail({super.key, this.type = '', this.id = ''});
  final String type, id;
}

class StremioSearch extends StremioLink {
  const StremioSearch({super.key, this.query = ''});
  final String query;
}

class StremioDiscover extends StremioLink {
  const StremioDiscover({
    super.key,
    this.manifestUrl = '',
    this.type = '',
    this.catalogId = '',
    this.genre,
  });
  final String manifestUrl, type, catalogId;
  final String? genre;
}
