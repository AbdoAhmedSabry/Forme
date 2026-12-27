import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({super.key, required this.onFilter});

  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) {
    return Row(
                  children: [
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(hintText: 'Search furniture', prefixIcon: Icon(Icons.search, size: 20)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CircleAction(icon: Icons.tune, onTap: onFilter, filled: true, size: 46),
                  ],
                );
  }
}
