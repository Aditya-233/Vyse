import 'package:flutter/material.dart';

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
