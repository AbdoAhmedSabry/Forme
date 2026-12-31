import 'package:cached_network_image/cached_network_image.dart';
import 'package:forme/core/cache/file_cache.dart';
import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';

const productTileColor = Color(0xFFF1EAE2);

TextStyle shopText(double size, [FontWeight weight = FontWeight.w800, Color color = AppColors.textPrimary]) =>
    TextStyle(fontFamily: 'Urbanist', fontSize: size, fontWeight: weight, color: color);

class ProductImage extends StatelessWidget {
  const ProductImage(this.url, {super.key});

  final String? url;

  @override
  Widget build(BuildContext context) {
    const icon = Center(child: Icon(Icons.chair_outlined, color: AppColors.primary));
    if (url == null) return icon;
    return CachedNetworkImage(
      imageUrl: url!,
      cacheManager: fileCache,
      fit: BoxFit.contain,
      errorWidget: (_, __, ___) => icon,
    );
  }
}

class CircleAction extends StatelessWidget {
  const CircleAction({super.key, required this.icon, required this.onTap, this.filled = false, this.size = 40});

  final IconData icon;
  final VoidCallback onTap;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) => IconButton(
        onPressed: onTap,
        style: IconButton.styleFrom(
          backgroundColor: filled ? AppColors.primary : AppColors.surface,
          foregroundColor: filled ? AppColors.surface : AppColors.primary,
          side: const BorderSide(color: AppColors.border),
          fixedSize: Size.square(size),
          minimumSize: Size.square(size),
          padding: EdgeInsets.zero,
        ),
        icon: Icon(icon, size: size * 0.5),
      );
}

BoxDecoration cardBox(double radius) => BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
    );
