import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';

const productTileColor = Color(0xFFF1EAE2);

TextStyle shopText(double size, [FontWeight weight = FontWeight.w800, Color color = AppColors.textPrimary]) =>
    TextStyle(fontFamily: 'Urbanist', fontSize: size, fontWeight: weight, color: color);

class ProductImage extends StatelessWidget {
  const ProductImage(this.name, {super.key});

  final String name;

  @override
  Widget build(BuildContext context) => Image.asset(
        'assets/images/$name.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.chair_outlined, color: AppColors.primary)),
      );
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
