import 'package:flutter/material.dart';

bool looksLikeStreamLink(String s) {
  final t = s.trim().toLowerCase();
  return t.startsWith('http://') || t.startsWith('https://');
}

Future<bool> openStreamLink(BuildContext context, String raw) async => false;
