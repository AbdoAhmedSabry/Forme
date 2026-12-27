import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class ProductGallery extends StatelessWidget {
  const ProductGallery({super.key, required this.images, required this.selected, required this.onSelected});

  final List<String> images;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 320,
          decoration: BoxDecoration(color: productTileColor, borderRadius: BorderRadius.circular(20)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ProductImage(images[selected]),
              Positioned(
                left: 12,
                bottom: 12,
                child: FilledButton.tonalIcon(
                  onPressed: () {},
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 32), backgroundColor: AppColors.surface),
                  icon: const Icon(Icons.rotate_right, size: 16),
                  label: const Text('360° view'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            for (var i = 0; i < images.length; i++)
              GestureDetector(
                onTap: () => onSelected(i),
                child: Container(
                  width: 54,
                  height: 50,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: productTileColor,
                    borderRadius: BorderRadius.circular(10),
                    border: i == selected ? Border.all(color: AppColors.primary, width: 1.5) : null,
                  ),
                  child: ProductImage(images[i]),
                ),
              ),
            const Spacer(),
            Text('0${selected + 1} / 0${images.length}', style: shopText(10, FontWeight.w800, AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }
}
