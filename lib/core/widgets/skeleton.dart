import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';

class Skeleton extends StatefulWidget {
  const Skeleton({super.key});

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late final controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))
    ..repeat(reverse: true);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: Tween(begin: 0.4, end: 1.0).animate(controller),
        child: Column(
          children: [
            for (var i = 0; i < 3; i++)
              Container(
                height: 120,
                margin: const EdgeInsets.only(top: 12),
                decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(18)),
              ),
          ],
        ),
      );
}
