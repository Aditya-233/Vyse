import 'auto_sync.dart' show AutoSyncVerdict;

class Heard {
  const Heard(this.at, this.speech, {this.words});
  final double at;
  final List<dynamic> speech;
  final HeardWords? words;
  dynamic noSuchMethod(Invocation i) => null;
}

class HeardWords {
  const HeardWords(this.start, this.end, this.words, {this.language = ''});
  final List<SpokenWord> words;
  final String language;
  final double start, end;
  dynamic noSuchMethod(Invocation i) => null;
}

class SpokenWord {
  const SpokenWord([this.start = 0.0, this.end = 0.0, this.text = '', this.sure = 1.0]);
  final String text;
  final double start, end, sure;
}

bool tooHeavyToHear({int? lines, bool tv = false}) => true;
Future<AutoSyncVerdict> fitInBackground(dynamic a, dynamic b, dynamic c, {bool whole = false}) async => const AutoSyncVerdict();
Future<AutoSyncVerdict> fitToSpeechInBackground(dynamic a, dynamic b, [dynamic c, dynamic whisper]) async => const AutoSyncVerdict();
Future<AutoSyncVerdict> fitThroughBridgeInBackground(dynamic a, dynamic b, dynamic c) async => const AutoSyncVerdict();
double? checkSpeech(dynamic a, dynamic b, dynamic c) => null;
double? checkWords(dynamic a, dynamic b, dynamic c) => null;
List<double> listenAt(dynamic lines, double duration, [double position = 0.0]) => const [];
