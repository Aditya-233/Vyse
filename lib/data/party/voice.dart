import 'package:flutter/foundation.dart';

enum VoiceState { off, on, connecting, connected, error }

class Voice {
  static final state = ValueNotifier<VoiceState>(VoiceState.off);
  static final micOn = ValueNotifier<bool>(false);
  static final talking = ValueNotifier<Set<String>>(const {});
  static final speaking = ValueNotifier<Set<String>>(const {});
  static final noMic = ValueNotifier<bool>(false);
  static final deafened = ValueNotifier<bool>(false);
  static final pushToTalk = ValueNotifier<bool>(false);
  static final inCall = ValueNotifier<Map<String, dynamic>>(const {});
  static Future<void> start() async {}
  static void toggleMic() {}
  static void toggleDeafen() {}
}
