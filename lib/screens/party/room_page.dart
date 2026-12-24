import 'package:flutter/widgets.dart';

class RoomMiniPlayer extends StatelessWidget {
  const RoomMiniPlayer({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class DmMessage {
  const DmMessage({this.id = '', this.text = ''});
  final String id, text;
  dynamic noSuchMethod(Invocation i) => null;
}

class ReplyNotice {
  const ReplyNotice({this.id = '', this.text = ''});
  final String id, text;
  dynamic noSuchMethod(Invocation i) => null;
}

class WatchState {
  const WatchState();
  dynamic noSuchMethod(Invocation i) => null;
}

class Span {
  const Span([this.start = Duration.zero, this.end = Duration.zero, this.text = '']);
  final Duration start, end;
  final String text;
}

class WhisperEngine {
  Future<List<Span>> transcribe(dynamic a) async => const [];
  void dispose() {}
}

List<Span> spokenLines(dynamic a, [dynamic b]) => const [];
Future<void> openRoom(dynamic context, {dynamic room, bool theater = false}) async {}
