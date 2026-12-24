import 'package:flutter/material.dart';

class MagnetLink {
  const MagnetLink({this.hash = ''});
  final String hash;
}

class PastedLink {
  const PastedLink({
    this.raw = '',
    this.url = '',
    this.kind = '',
    this.isMagnet = false,
    this.how = '',
    this.magnet,
    this.what = '',
  });
  final String raw, url, kind, how, what;
  final MagnetLink? magnet;
  final bool isMagnet;
  static PastedLink? parse(String raw) => null;
  dynamic noSuchMethod(Invocation i) => null;
}

Future<bool> playPastedLink(BuildContext context, PastedLink link) async => false;
Future<void> playDirect(BuildContext context, dynamic playback) async {}

bool looksLikeStreamLink(String s) {
  final t = s.trim().toLowerCase();
  return t.startsWith('http://') || t.startsWith('https://');
}

Future<bool> openStreamLink(BuildContext context, String raw) async => false;
