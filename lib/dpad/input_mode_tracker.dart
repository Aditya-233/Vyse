import 'package:flutter/widgets.dart';

enum InputMode { keyboard, pointer }

class InputModeTracker extends StatelessWidget {
  const InputModeTracker({super.key, required this.child});
  final Widget child;

  static final ValueNotifier<InputMode> mode = ValueNotifier(InputMode.pointer);
  static ValueNotifier<InputMode> get currentMode => mode;

  static InputMode of(BuildContext context, {bool listen = true}) => InputMode.pointer;
  static bool isKeyboardMode(BuildContext context, {bool listen = true}) => false;
  static void setMode(InputMode next) => mode.value = next;

  @override
  Widget build(BuildContext context) => child;
}
