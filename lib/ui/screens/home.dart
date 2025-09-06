import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/dish.dart';
import 'package:food_demo/ui/screens/restaurant.dart';
import 'package:food_demo/ui/widgets.dart';
import 'package:provider/provider.dart';
import '../../core/models.dart';

import '../../core/router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final schema = context.read<AppSchema>();
    final data = schema.data;

    return Scaffold(
      appBar: AppBar(
        title: Text(schema.screens.home.cfg['appBar']['title'] as String),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HeroBanner(),
          const SizedBox(height: 16),
          _Categories(
            chips: List<String>.from(
              schema.screens.home.cfg['sections'][1]['chips'],
            ),
          ),
          const SizedBox(height: 16),
          Text('Popular', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          ...data.popularDishes.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CardDish(
                dish: d,
                onTap: () => Navigator.of(
                  context,
                ).pushNamed(DishScreen.route, arguments: {'dishId': d.id}),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Near You', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          ...data.nearbyRestaurants.map((r) => _RestaurantRow(r: r)),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Image.asset(
            'assets/hero/healthy.jpg',
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.black45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    'Best healthy food near you',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: () =>
                      DefaultTabController.of(context)?.animateTo(1),
                  child: const Text('Explore'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Categories extends StatelessWidget {
  final List<String> chips;
  const _Categories({required this.chips});
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: chips.map((c) => Chip(label: Text(c))).toList(),
    );
  }
}

class _RestaurantRow extends StatelessWidget {
  final Restaurant r;
  const _RestaurantRow({required this.r});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(r.image, width: 64, height: 64, fit: BoxFit.cover),
      ),
      title: Text(r.name),
      subtitle: Text('${r.rating} • ${r.deliveryTime} • ${r.distanceKm} km'),
      onTap: () => Navigator.of(
        context,
      ).pushNamed(RestaurantScreen.route, arguments: r.id),
    );
  }
}
