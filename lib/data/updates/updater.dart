import 'package:flutter/foundation.dart';

enum UpdateStage { idle, checking, available, downloading, verifying, ready, installing, handedOver, failed, error, upToDate }

class UpdateFile {
  const UpdateFile({this.name = '', this.url = '', this.size = 0, this.sha256 = ''});
  final String name, url, sha256;
  final int size;
}

class UpdateInfo {
  const UpdateInfo({
    this.version = '',
    this.notes = '',
    this.url = '',
    this.files = const [],
  });
  final String version, notes, url;
  final List<UpdateFile> files;
}

class Updater extends ChangeNotifier {
  static final Updater instance = Updater();
  static bool get byPhone => false;

  UpdateStage stage = UpdateStage.idle;
  UpdateInfo? available;
  UpdateInfo? newer;
  double progress = 0;
  String? error;
  bool shownThisRun = false;
  bool get hasUpdate => false;
  bool get isBusy => false;
  bool get busy => false;
  bool shouldOffer([dynamic a]) => false;

  Future<void> initialize() async {}
  Future<void> check({bool manual = false, bool force = false}) async {}
  Future<void> download() async {}
  Future<void> install() async {}
  void dismiss() {}
  void start() {}
}
