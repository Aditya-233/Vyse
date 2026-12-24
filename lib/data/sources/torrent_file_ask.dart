class TorrentFileChoice {
  const TorrentFileChoice({this.index = 0, this.name = '', this.size = 0});
  final int index, size;
  final String name;
}

Future<TorrentFileChoice?> askTorrentFile(dynamic context, List<TorrentFileChoice> files) async => null;
