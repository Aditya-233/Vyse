import 'package:flutter/material.dart';

class FocusRingTarget extends StatelessWidget {
  const FocusRingTarget({super.key, required this.child, this.borderRadius});
  final Widget child;
  final BorderRadius? borderRadius;
  @override Widget build(BuildContext context) => child;
}
