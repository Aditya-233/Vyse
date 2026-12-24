import 'package:flutter/material.dart';

class AddonHome {
  static bool get enabled => false;
  static bool get hasRows => false;
  static List<dynamic> get rows => const [];
  static List<dynamic> get catalogs => const [];
  static Future<void> load([dynamic a]) async {}
  dynamic noSuchMethod(Invocation i) => null;
}

class ShelfLook {
  const ShelfLook({this.title = '', this.shape, this.items = const []});
  final String title;
  final dynamic shape;
  final List<dynamic> items;
  dynamic noSuchMethod(Invocation i) => null;
}

class AddonSection extends StatelessWidget {
  const AddonSection({super.key, this.shelf, this.onTap, this.catalog, this.shape});
  final dynamic shelf, onTap, catalog, shape;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class NoMetadata extends StatelessWidget {
  const NoMetadata({super.key});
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
