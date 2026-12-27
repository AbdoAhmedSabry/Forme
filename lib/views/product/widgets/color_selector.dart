import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class ColorSelector extends StatelessWidget {
  const ColorSelector({super.key, required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  static const finishes = {'Cognac': Color(0xFFA65A37), 'Oat': Color(0xFFD6C3A6), 'Forest': Color(0xFF4C6659)};

  @override
  Widget build(BuildContext context) {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Color: $selected', style: shopText(13)),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final finish in finishes.entries)
                      GestureDetector(
                        onTap: () => onSelected(finish.key),
                        child: Container(
                          margin: const EdgeInsets.only(right: 7),
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surface,
                            border: Border.all(color: finish.key == selected ? AppColors.primary : AppColors.surface, width: 1.4),
                          ),
                          child: CircleAvatar(radius: 10, backgroundColor: finish.value),
                        ),
                      ),
                  ],
                ),
              ],
            );
  }
}
