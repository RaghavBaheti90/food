import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/dish.dart';
import 'package:food_demo/ui/widgets.dart';
import 'package:provider/provider.dart';
import '../../state/favorites_state.dart';

import '../../core/router.dart';

class FavoritesScreen extends StatelessWidget {
  static const route = '/favorites';
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        childAspectRatio: 1.1,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: favs.dishes
            .map(
              (d) => CardDish(
                dish: d,
                onTap: () => Navigator.of(
                  context,
                ).pushNamed(DishScreen.route, arguments: {'dishId': d.id}),
              ),
            )
            .toList(),
      ),
    );
  }
}
