class Heard {
  const Heard({this.words = const []});
  final List<dynamic> words;
  dynamic noSuchMethod(Invocation i) => null;
}

class HeardWords {
  const HeardWords();
  dynamic noSuchMethod(Invocation i) => null;
}

class SpokenWord {
  const SpokenWord([this.word = '', this.start = Duration.zero, this.end = Duration.zero]);
  final String word;
  final Duration start, end;
}

bool tooHeavyToHear([dynamic a]) => true;
Future<dynamic> fitInBackground(dynamic a, [dynamic b, dynamic c]) async => null;
Future<dynamic> fitToSpeechInBackground(dynamic a, [dynamic b, dynamic c]) async => null;
Future<dynamic> fitThroughBridgeInBackground(dynamic a, [dynamic b, dynamic c]) async => null;
Future<dynamic> checkSpeech(dynamic a, [dynamic b, dynamic c]) async => null;
Future<dynamic> checkWords(dynamic a, [dynamic b, dynamic c]) async => null;
