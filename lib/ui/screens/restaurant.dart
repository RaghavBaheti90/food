import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/dish.dart';
import 'package:food_demo/ui/widgets.dart';
import 'package:provider/provider.dart';
import '../../core/models.dart';

import '../../core/router.dart';

class RestaurantScreen extends StatelessWidget {
  static const route = '/restaurant';
  final String restaurantId;
  const RestaurantScreen({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    final schema = context.read<AppSchema>();
    final menu = schema.data.restaurants[restaurantId]!;
    final dishMap = schema.data.dishes;

    List<Widget> section(String title, List<String> ids) {
      if (ids.isEmpty) return [];
      return [
        const SizedBox(height: 12),
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        ...ids.map((id) {
          final d = dishMap[id]!;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CardDish(
              dish: d,
              onTap: () => Navigator.of(
                context,
              ).pushNamed(DishScreen.route, arguments: {'dishId': d.id}),
            ),
          );
        }),
      ];
    }

    return Scaffold(
      appBar: AppBar(title: Text(menu.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(menu.banner, height: 160, fit: BoxFit.cover),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.star, color: Color(0xFFF59E0B), size: 18),
              const SizedBox(width: 4),
              Text(menu.rating.toStringAsFixed(1)),
              const SizedBox(width: 12),
              const Icon(Icons.timer, size: 18),
              const SizedBox(width: 4),
              Text(menu.deliveryTime),
              const SizedBox(width: 12),
              const Icon(Icons.place, size: 18),
              const SizedBox(width: 4),
              Text('${menu.distanceKm} km'),
            ],
          ),
          ...section('Recommended', menu.recommended),
          ...section('Salads', menu.salads),
          ...section('Burgers', menu.burgers),
        ],
      ),
    );
  }
}
