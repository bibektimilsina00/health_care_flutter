// lib/widgets/coming_soon_overlay.dart
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class ComingSoonOverlay extends StatelessWidget {
  final String title;
  const ComingSoonOverlay({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        // Background page (optional)
        Center(
          child: Text(
            'Background page for $title',
            style: TextStyle(color: scheme.onSurface.withOpacity(.3)),
          ),
        ),
        // Glass blur layer
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(color: Colors.transparent),
        ),
        // Banner
        Center(
          child: Container(
            margin: const EdgeInsets.all(40),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withOpacity(
                isDark ? .25 : .45,
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: scheme.outlineVariant.withOpacity(.4),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: scheme.shadow.withOpacity(.08),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: ShimmerText(
              text: '$title\nComing Soon',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: scheme.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---- Shimmer animation widget ----
class ShimmerText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  const ShimmerText({super.key, required this.text, this.style});

  @override
  State<ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<ShimmerText>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [
              Colors.white,
              Theme.of(context).colorScheme.primary,
              Colors.white,
            ],
            stops: const [0.1, 0.5, 0.9],
            transform: GradientRotation(_ctrl.value * 3.14 * 2),
          ).createShader(bounds),
          child: Text(
            widget.text,
            textAlign: TextAlign.center,
            style: widget.style,
          ),
        );
      },
    );
  }
}
