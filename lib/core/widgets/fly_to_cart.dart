import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forme/core/widgets/product_widgets.dart';

void flyToCart(BuildContext from, GlobalKey cart, String? image) {
  HapticFeedback.lightImpact();
  final start = from.findRenderObject() as RenderBox?;
  final end = cart.currentContext?.findRenderObject() as RenderBox?;
  if (start == null || end == null) return;
  final a = start.localToGlobal(start.size.center(Offset.zero));
  final b = end.localToGlobal(end.size.center(Offset.zero));
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
      onEnd: () => entry.remove(),
      builder: (_, t, child) {
        final size = 90 - 70 * t;
        final point = Offset.lerp(a, b, t)! - Offset(0, 120 * 4 * t * (1 - t));
        return Positioned(left: point.dx - size / 2, top: point.dy - size / 2, width: size, height: size, child: child!);
      },
      child: IgnorePointer(child: ProductImage(image)),
    ),
  );
  Overlay.of(from, rootOverlay: true).insert(entry);
}
