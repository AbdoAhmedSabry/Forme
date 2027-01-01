import 'package:flutter/material.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({super.key, required this.controller, required this.onChanged, required this.onFilter});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(hintText: 'Search furniture', prefixIcon: Icon(Icons.search, size: 20)),
            ),
          ),
          const SizedBox(width: 8),
          CircleAction(icon: Icons.tune, onTap: onFilter, filled: true, size: 46),
        ],
      );
}
