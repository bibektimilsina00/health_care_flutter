import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

class GlassLiquidRefresh extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;

  const GlassLiquidRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidPullToRefresh(
      onRefresh: onRefresh,
      color: Colors.transparent,
      backgroundColor: Colors.transparent,

      animSpeedFactor: 2,
      showChildOpacityTransition: false,
      child: child,
    );
  }
}
