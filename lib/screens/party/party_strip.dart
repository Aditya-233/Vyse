import 'package:flutter/material.dart';

class PartyStrip extends StatelessWidget {
  const PartyStrip({super.key, this.onTap, this.room, this.controlsUp = false, this.touch = false, this.compact = false, this.onDone});
  final dynamic onTap, room, onDone;
  final bool controlsUp, touch, compact;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}
