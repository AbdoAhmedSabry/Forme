import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});


  @override
  Widget build(BuildContext context) {
    return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('THE FORME EDIT / 01', style: shopText(10, FontWeight.w800, AppColors.primary).copyWith(letterSpacing: 1.65)),
                          const SizedBox(height: 6),
                          Text('Discover the\nBest Furniture', style: shopText(32).copyWith(height: 1.06)),
                        ],
                      ),
                    ),
                    const CircleAvatar(radius: 21, backgroundImage: AssetImage('assets/images/alex.png')),
                  ],
                );
  }
}
