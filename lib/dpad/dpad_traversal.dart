import 'package:flutter/material.dart';
export 'dpad_root.dart' show Dpad, afterBuild, DpadInsets, BackKeyCoordinator;
export 'dpad_navigator.dart' show backBindings;

typedef DpadExit = bool Function(TraversalDirection direction);

class DpadRegionNode extends FocusScopeNode {
  DpadRegionNode({
    super.debugLabel,
    this.id,
    this.onExit,
    this.enterTo,
    this.restoreMemory = true,
  });

  final Object? id;
  final DpadExit? onExit;
  final Object? enterTo;
  final bool restoreMemory;
}

class DpadRegion extends StatelessWidget {
  const DpadRegion({
    super.key,
    required this.child,
    this.node,
    this.id,
    this.onExit,
    this.enterTo,
    this.autofocus = false,
    this.skipTraversal = false,
    this.canRequestFocus = true,
    this.restoreMemory = true,
    this.debugLabel,
  });

  final Widget child;
  final DpadRegionNode? node;
  final Object? id;
  final DpadExit? onExit;
  final Object? enterTo;
  final bool autofocus;
  final bool skipTraversal;
  final bool canRequestFocus;
  final bool restoreMemory;
  final String? debugLabel;

  @override
  Widget build(BuildContext context) => child;
}

class DpadRail extends StatefulWidget {
  const DpadRail({
    super.key,
    required this.child,
    this.id,
    this.axis = Axis.horizontal,
    this.onExit,
    this.onEdge,
    this.controller,
    this.debugLabel,
    this.loop = false,
    this.remember = true,
  });

  final Widget child;
  final Object? id;
  final Axis axis;
  final DpadExit? onExit;
  final dynamic onEdge;
  final ScrollController? controller;
  final String? debugLabel;
  final bool loop;
  final bool remember;

  @override
  State<DpadRail> createState() => DpadRailState();
}

class DpadRailState extends State<DpadRail> {
  void reset() {}
  void focusFirst() {}
  @override
  Widget build(BuildContext context) => widget.child;
}

class DpadStart extends StatelessWidget {
  const DpadStart({super.key, required this.child, this.enabled = true, this.start = false, this.node});
  final Widget child;
  final bool enabled, start;
  final FocusNode? node;
  @override
  Widget build(BuildContext context) => child;
}

class DpadLoading extends StatelessWidget {
  const DpadLoading({super.key, required this.child, this.loading = true});
  final Widget child;
  final bool loading;
  @override
  Widget build(BuildContext context) => child;
}

class DpadTraversalPolicy extends ReadingOrderTraversalPolicy {
  DpadTraversalPolicy({super.requestFocusCallback});
}
