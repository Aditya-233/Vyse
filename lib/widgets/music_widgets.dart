import 'package:flutter/material.dart';

class MusicTrackCard extends StatelessWidget {
  const MusicTrackCard({super.key, this.track, this.onTap});
  final dynamic track;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class MusicMiniPlayer extends StatelessWidget {
  const MusicMiniPlayer({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
