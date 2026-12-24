import 'package:flutter/foundation.dart';

const accountServer = '';

class AccountUser {
  const AccountUser({this.id = '', this.email = '', this.name = '', this.username = '', this.statusMode = ''});
  final String id, email, name, username, statusMode;
}

class Account {
  static final user = ValueNotifier<AccountUser?>(null);
  static Future<void> initialize() async {}
  static String describe([Object? e]) => e == null ? '' : '$e';
  static bool get signedIn => false;
  static Future<void> signOut() async {}
}
