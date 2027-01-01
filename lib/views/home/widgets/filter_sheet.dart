import 'package:flutter/material.dart';
import 'package:forme/core/widgets/product_widgets.dart';
import 'package:forme/models/product_filter.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key, required this.sort, required this.maxPrice});

  final ProductSort sort;
  final num? maxPrice;

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late ProductSort sort = widget.sort;
  late num? maxPrice = widget.maxPrice;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sort by', style: shopText(18)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final option in ProductSort.values)
                    ChoiceChip(label: Text(option.label), selected: sort == option, onSelected: (_) => setState(() => sort = option)),
                ],
              ),
              const SizedBox(height: 16),
              Text('Price', style: shopText(18)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final price in const [null, 100, 200, 500])
                    ChoiceChip(
                      label: Text(price == null ? 'Any' : 'Up to \$$price'),
                      selected: maxPrice == price,
                      onSelected: (_) => setState(() => maxPrice = price),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.pop(context, (sort, maxPrice)),
                child: const Text('Show results'),
              ),
            ],
          ),
        ),
      );
}
