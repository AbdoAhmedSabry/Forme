import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class ProductGallery extends StatelessWidget {
  const ProductGallery({
    super.key,
    required this.images,
    required this.selected,
    required this.onSelected,
    required this.glbUrl,
    required this.show3d,
    required this.onToggle,
  });

  final List<String> images;
  final int selected;
  final ValueChanged<int> onSelected;

  final String? glbUrl;
  final bool show3d;
  final VoidCallback onToggle;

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
              if (show3d && glbUrl != null)
                ModelViewer(key: ValueKey(glbUrl), src: glbUrl!, cameraControls: true, autoRotate: true)
              else
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  child: ProductImage(
                    images.isEmpty ? null : images[selected],
                    key: ValueKey(images.isEmpty ? null : images[selected]),
                  ),
                ),
              if (glbUrl != null)
              Positioned(
                left: 12,
                bottom: 12,
                child: FilledButton.tonalIcon(
                  onPressed: onToggle,
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 32), backgroundColor: AppColors.surface),
                  icon: const Icon(Icons.rotate_right, size: 16),
                  label: Text(show3d ? 'Photos' : '360° view'),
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
            if (images.isNotEmpty) Text('0${selected + 1} / 0${images.length}', style: shopText(10, FontWeight.w800, AppColors.textSecondary)),
          ],
        ),
      ],
    );
  }
}
