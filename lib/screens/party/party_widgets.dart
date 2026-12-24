import 'package:flutter/material.dart';
export '../../data/party/dms.dart' show Dms;
export '../../data/party/alerts.dart' show PartyAlerts;
export '../../data/party/party.dart' show PartyMutes, Lounge, RoomMember;
export 'room_page.dart' show DmMessage, ReplyNotice, WatchState, openRoom;

class PartyAvatar extends StatelessWidget {
  const PartyAvatar({super.key, this.user, this.name, this.url, this.size = 28});
  final dynamic user, name, url;
  final double size;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class RadioMiniBar extends StatelessWidget {
  const RadioMiniBar({super.key});
  static final pagesOpen = ValueNotifier<int>(0);
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

class ActiveMiniPlayer extends StatelessWidget {
  const ActiveMiniPlayer({super.key, this.radioOnScreen = false});
  final bool radioOnScreen;
  @override Widget build(BuildContext context) => const SizedBox.shrink();
}

Future<void> openLounge(dynamic context, dynamic lounge) async {}
Future<void> openDm(dynamic context, dynamic dm) async {}
Future<bool> allowP2p(dynamic context) async => false;
