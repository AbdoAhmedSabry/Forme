import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product.dart';

class ColorSelector extends StatelessWidget {
  const ColorSelector({super.key, required this.variants, required this.selected, required this.onSelected});

  final List<Variant> variants;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Color: ${variants[selected].name}', style: shopText(13)),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < variants.length; i++)
                      GestureDetector(
                        onTap: () => onSelected(i),
                        child: Container(
                          margin: const EdgeInsets.only(right: 7),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surface,
                            border: Border.all(color: i == selected ? AppColors.primary : AppColors.surface, width: 1.4),
                          ),
                          child: CircleAvatar(radius: 10, backgroundColor: Color(int.parse('FF${variants[i].hex.substring(1)}', radix: 16))),
                        ),
                      ),
                  ],
                ),
              ],
            );
  }
}
