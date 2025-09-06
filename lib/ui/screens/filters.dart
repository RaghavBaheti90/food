import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/filters_state.dart';

class FiltersScreen extends StatelessWidget {
  static const route = '/filters';
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final f = context.watch<FiltersState>();
    final price = RangeValues(f.minPrice ?? 0, f.maxPrice ?? 100);
    double minRating = f.minRating ?? 1;

    return Scaffold(
      appBar: AppBar(title: const Text('Filter')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Category'),
          Wrap(
            spacing: 8,
            children: ['Food', 'Drinks', 'Dessert']
                .map(
                  (c) => FilterChip(
                    label: Text(c),
                    selected: f.categories.contains(c),
                    onSelected: (_) => f.toggleCategory(c),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          const Text('Price'),
          RangeSlider(
            min: 0,
            max: 100,
            divisions: 100,
            values: price,
            onChanged: (v) => f.setPrice(v.start, v.end),
          ),
          const SizedBox(height: 16),
          const Text('Rating'),
          Slider(
            min: 1,
            max: 5,
            divisions: 4,
            value: minRating,
            onChanged: (v) => f.setRating(v),
          ),
          const SizedBox(height: 16),
          const Text('Ingredients'),
          Wrap(
            spacing: 8,
            children: ['Vegan', 'Sugar', 'Meat', 'Gluten Free']
                .map(
                  (c) => FilterChip(
                    label: Text(c),
                    selected: f.ingredients.contains(c),
                    onSelected: (_) => f.toggleIngredient(c),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
