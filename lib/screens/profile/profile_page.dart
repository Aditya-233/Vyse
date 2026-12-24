import 'package:flutter/material.dart';
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, this.initialSection, this.initialTab, this.addons = false});
  static const String route = '/profile';
  final dynamic initialSection, initialTab;
  final bool addons;
  static void open(BuildContext context, {dynamic section, dynamic tab}) {}
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.user, this.size = 32});
  final dynamic user;
  final double size;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}
