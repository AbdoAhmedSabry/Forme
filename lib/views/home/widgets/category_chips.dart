import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key, required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final name in const ['All', 'Chairs', 'Sofas', 'Tables', 'Lighting'])
                        Padding(
                          padding: const EdgeInsets.only(right: 7),
                          child: ChoiceChip(
                            label: Text(name),
                            selected: selected == name,
                            showCheckmark: false,
                            shape: const StadiumBorder(),
                            selectedColor: AppColors.primary,
                            backgroundColor: AppColors.surface,
                            labelStyle: shopText(13, FontWeight.w700, selected == name ? AppColors.surface : AppColors.primary),
                            onSelected: (_) => onSelected(name),
                          ),
                        ),
                    ],
                  ),
                );
  }
}
