import 'package:flutter/material.dart';

class TrackSelectionController extends ChangeNotifier {
  final selected = <String>{};
  bool get active => false;
  int get count => 0;
  void clear() {}
  void toggle(String id) {}
}

class SelectionBar extends StatelessWidget {
  const SelectionBar({super.key, this.controller, this.tracks});
  final dynamic controller, tracks;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

void showAddToPlaylist(BuildContext context, dynamic tracks) {}
Future<void> playTracks(dynamic tracks, {int index = 0}) async {}
String songCount(int n) => '$n songs';
