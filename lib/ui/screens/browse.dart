import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/dish.dart';
import 'package:food_demo/ui/screens/filters.dart';
import 'package:food_demo/ui/widgets.dart';
import 'package:provider/provider.dart';

import '../../core/models.dart';

import '../../state/filters_state.dart';
import '../../core/router.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final schema = context.read<AppSchema>();
    final filters = context.watch<FiltersState>();
    final data = schema.data;
    final dishes = data.dishes.values.where(filters.applyToDish).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Nearby Restaurants'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () =>
                Navigator.of(context).pushNamed(FiltersScreen.route),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: dishes
            .map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: CardDish(
                  dish: d,
                  onTap: () => Navigator.of(
                    context,
                  ).pushNamed(DishScreen.route, arguments: {'dishId': d.id}),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
