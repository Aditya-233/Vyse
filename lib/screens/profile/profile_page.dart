import 'package:flutter/material.dart';
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, this.initialSection, this.initialTab});
  final dynamic initialSection, initialTab;
  static void open(BuildContext context, {dynamic section, dynamic tab}) {}
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}
