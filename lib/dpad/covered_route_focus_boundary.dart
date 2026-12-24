import 'package:flutter/widgets.dart';

class CoveredRouteFocusBoundary extends StatelessWidget {
  const CoveredRouteFocusBoundary({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => child;
}
