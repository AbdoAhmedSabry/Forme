import 'package:flutter/material.dart';
import 'package:forme/core/theme/app_colors.dart';
import 'package:forme/core/widgets/product_widgets.dart';

class QuantitySelector extends StatelessWidget {
  const QuantitySelector({super.key, required this.quantity, required this.onChanged});

  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quantity', style: shopText(13)),
                const SizedBox(height: 8),
                Container(
                  decoration: cardBox(20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: quantity > 1 ? () => onChanged(quantity - 1) : null,
                        icon: const Icon(Icons.remove, size: 16),
                      ),
                      Text('$quantity', style: shopText(14)),
                      IconButton(onPressed: () => onChanged(quantity + 1), icon: const Icon(Icons.add, size: 16)),
                    ],
                  ),
                ),
              ],
            );
  }
}
