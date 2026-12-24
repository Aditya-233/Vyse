import 'package:flutter/widgets.dart';
class WhoIsWatchingPage extends StatelessWidget {
  const WhoIsWatchingPage({super.key, this.atStart = false, this.then});
  final bool atStart;
  final Widget Function()? then;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
