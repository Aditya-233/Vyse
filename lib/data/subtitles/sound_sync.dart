class Heard {
  const Heard(this.at, this.speech, {this.words});
  final double at;
  final List<dynamic> speech;
  final dynamic words;
  dynamic noSuchMethod(Invocation i) => null;
}

class HeardWords {
  const HeardWords([this.words = const [], this.language = '', this.start = 0.0]);
  final List<dynamic> words;
  final String language;
  final double start;
  dynamic noSuchMethod(Invocation i) => null;
}

class SpokenWord {
  const SpokenWord([this.word = '', this.start = Duration.zero, this.end = Duration.zero]);
  final String word;
  final Duration start, end;
}

bool tooHeavyToHear({int? lines, bool tv = false}) => true;
Future<dynamic> fitInBackground(dynamic a, dynamic b, dynamic c, {bool whole = false}) async => null;
Future<dynamic> fitToSpeechInBackground(dynamic a, dynamic b, dynamic c, {dynamic whisper}) async => null;
Future<dynamic> fitThroughBridgeInBackground(dynamic a, dynamic b, dynamic c) async => null;
double? checkSpeech(dynamic a, dynamic b, dynamic c) => null;
double? checkWords(dynamic a, dynamic b, dynamic c) => null;
List<double> listenAt(dynamic lines, double duration, [double position = 0.0]) => const [];
