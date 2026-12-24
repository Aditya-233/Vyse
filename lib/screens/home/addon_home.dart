import 'package:flutter/material.dart';
import '../../data/catalog/tmdb.dart';
export '../../dpad/dpad_root.dart' show afterBuild;

class AddonHome {
  static bool get enabled => false;
  static bool get hasRows => false;
  static List<dynamic> get rows => const [];
  static List<dynamic> get catalogs => const [];
  static bool isAllowedOnHome(dynamic a, [dynamic b]) => false;
  static Future<List<Media>> hero([dynamic a]) async => const [];
  static dynamic split([dynamic a]) => null;
  static dynamic get genreSource => null;
  static Future<void> load([dynamic a]) async {}
  dynamic noSuchMethod(Invocation i) => null;
}

class ShelfLook {
  const ShelfLook({
    this.title = '',
    this.shape,
    this.items = const [],
    this.landscapeWidth,
    this.logos = false,
    this.names = false,
    this.standIns = false,
  });
  final String title;
  final dynamic shape, landscapeWidth;
  final bool logos, names, standIns;
  final List<dynamic> items;
  dynamic noSuchMethod(Invocation i) => null;
}

class AddonSection extends StatelessWidget {
  const AddonSection({
    super.key,
    this.shelf,
    this.onTap,
    this.catalog,
    this.shape,
    this.addon,
    this.posterWidth,
    this.looks,
    this.collections,
  });
  final dynamic shelf, onTap, catalog, shape, addon, posterWidth, looks, collections;
  List<Widget> pieces([
    dynamic a,
    dynamic b,
  ]) => const [];
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class AddonGenreGrid extends StatelessWidget {
  const AddonGenreGrid({super.key, this.onTap, this.source, this.addon});
  final dynamic onTap, source, addon;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class NoMetadata extends StatelessWidget {
  const NoMetadata({super.key, this.compact = false, this.message});
  final bool compact;
  final String? message;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class AddonHomeRows extends StatelessWidget {
  const AddonHomeRows({super.key, this.onTap});
  final dynamic onTap;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class AddonHomeSliver extends StatelessWidget {
  const AddonHomeSliver({super.key, this.onTap, this.filter, this.shape});
  final dynamic onTap, filter, shape;
  @override Widget build(BuildContext context) => const SliverToBoxAdapter(child: SizedBox.shrink());
}
