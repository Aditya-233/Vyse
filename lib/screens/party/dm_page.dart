import 'package:flutter/material.dart';
export 'party_widgets.dart' show openDm;

class MiniChat {
  static final now = ValueNotifier<dynamic>(null);
  static void close() => now.value = null;
  static void open(dynamic p) => now.value = p;
  static void toggle([dynamic p]) => now.value = now.value == null ? p : null;
}

class MiniChatPanel extends StatelessWidget {
  const MiniChatPanel({super.key, this.partner, this.size, this.handle});
  final dynamic partner, size, handle;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class MiniChatBubble extends StatelessWidget {
  const MiniChatBubble({super.key, this.partner});
  static const double size = 56.0;
  final dynamic partner;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
