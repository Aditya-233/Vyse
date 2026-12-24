import 'package:flutter/material.dart';
class PluginIndexPage extends StatelessWidget {
  const PluginIndexPage({super.key, this.onInstalled, this.shortsOnly = false});
  final dynamic onInstalled;
  final bool shortsOnly;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}
