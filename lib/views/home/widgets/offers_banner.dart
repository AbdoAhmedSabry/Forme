import 'dart:async';

import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class OffersBanner extends StatefulWidget {
  const OffersBanner({super.key});

  @override
  State<OffersBanner> createState() => _OffersBannerState();
}

class _OffersBannerState extends State<OffersBanner> {
  static const slides = [
    ('NEW ARRIVALS', 'Meet this season’s chairs', Icons.chair_outlined),
    ('THE HOME EDIT', 'Sofas made for slow evenings', Icons.weekend_outlined),
    ('WARM LIGHT', 'Lamps that change a room', Icons.light_outlined),
  ];

  final controller = PageController();
  late final Timer timer;
  int page = 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!controller.hasClients) return;
      controller.animateToPage((page + 1) % slides.length,
          duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
    });
  }

  @override
  void dispose() {
    timer.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 130,
        child: PageView(
          controller: controller,
          onPageChanged: (index) => page = index,
          children: [
            for (final (tag, title, icon) in slides)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tag, style: shopText(10, FontWeight.w800, AppColors.textOnDarkMuted)),
                          const SizedBox(height: 6),
                          Text(title, style: shopText(20, FontWeight.w800, AppColors.surface)),
                        ],
                      ),
                    ),
                    Icon(icon, size: 64, color: AppColors.primarySoft),
                  ],
                ),
              ),
          ],
        ),
      );
}
