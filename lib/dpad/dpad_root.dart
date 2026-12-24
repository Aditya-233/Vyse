import 'package:flutter/widgets.dart';
export 'dpad_navigator.dart' show backBindings;
export 'key_event_utils.dart';

class Dpad {
  static final ValueNotifier<bool> active = ValueNotifier(false);
  static bool get enabled => false;
  static bool isBackKey(dynamic event) => false;
  static bool isSelectKey(dynamic event) => false;
  static bool handleBack(BuildContext context) => false;
  static Map<ShortcutActivator, VoidCallback> backBindings(VoidCallback onBack) => const {};
  static List<FocusNode> stopsUnder(dynamic a) => const [];
  static bool enter(dynamic a, {dynamic b, dynamic prefer}) => false;
  static bool stepOut(dynamic a, [dynamic b]) => false;
  static bool giveFocus(dynamic a, [dynamic b, dynamic where]) => false;
  static FocusNode? firstStop(dynamic a, {bool Function(FocusNode)? where}) => null;
}

class DpadRoot extends StatelessWidget {
  const DpadRoot({
    super.key,
    required this.child,
    this.onBack,
    this.debugLabel,
  });
  final Widget child;
  final VoidCallback? onBack;
  final String? debugLabel;
  @override
  Widget build(BuildContext context) => child;
}

class DpadBackScope extends StatelessWidget {
  const DpadBackScope({super.key, required this.child, this.onBack, this.enabled = true});
  final Widget child;
  final VoidCallback? onBack;
  final bool enabled;
  static bool handle([dynamic a]) => false;
  @override
  Widget build(BuildContext context) => child;
}

class DpadInsets extends StatelessWidget {
  const DpadInsets({super.key, required this.child, this.padding, this.insets});
  final Widget child;
  final EdgeInsetsGeometry? padding, insets;
  @override
  Widget build(BuildContext context) => child;
}

class BackKeyCoordinator {
  static bool handle([dynamic a]) => false;
  static bool consumeIfHandled([dynamic a]) => false;
}

bool afterBuild(VoidCallback fn) {
  WidgetsBinding.instance.addPostFrameCallback((_) => fn());
  return true;
}
