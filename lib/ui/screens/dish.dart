import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models.dart';
import '../../state/cart_state.dart';

class DishScreen extends StatefulWidget {
  static const route = '/dish';
  final String dishId;
  const DishScreen({super.key, required this.dishId});

  @override
  State<DishScreen> createState() => _DishScreenState();
}

class _DishScreenState extends State<DishScreen> {
  String size = 'small';
  final Set<String> extras = {};
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    final schema = context.read<AppSchema>();
    final dish = schema.data.dishes[widget.dishId]!;
    final cart = context.watch<CartState>();

    double priceDiff() {
      double diff = 0;
      switch (size) {
        case 'medium':
          diff += 1.5;
          break;
        case 'large':
          diff += 3;
          break;
      }
      if (extras.contains('cheese')) diff += 0.5;
      if (extras.contains('avocado')) diff += 1.0;
      if (extras.contains('egg')) diff += 0.8;
      return diff;
    }

    final price = (dish.price + priceDiff()) * qty;

    return Scaffold(
      appBar: AppBar(title: const Text('Dish Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(dish.image, height: 200, fit: BoxFit.cover),
          ),
          const SizedBox(height: 12),
          Text(dish.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.star, color: Color(0xFFF59E0B)),
              const SizedBox(width: 6),
              Text(dish.rating.toStringAsFixed(1)),
            ],
          ),
          const SizedBox(height: 8),
          Text(dish.description),
          const SizedBox(height: 16),
          Text('Size', style: Theme.of(context).textTheme.titleMedium),
          Wrap(
            spacing: 8,
            children: ['small', 'medium', 'large']
                .map(
                  (s) => ChoiceChip(
                    label: Text(s.toUpperCase() + s.substring(1)),
                    selected: size == s,
                    onSelected: (_) => setState(() => size = s),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Text('Add-ons', style: Theme.of(context).textTheme.titleMedium),
          Wrap(
            spacing: 8,
            children: ['cheese', 'avocado', 'egg']
                .map(
                  (e) => FilterChip(
                    label: Text(e.toUpperCase() + e.substring(1)),
                    selected: extras.contains(e),
                    onSelected: (v) {
                      setState(() {
                        v ? extras.add(e) : extras.remove(e);
                      });
                    },
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              IconButton(
                onPressed: () => setState(() => qty = qty > 1 ? qty - 1 : 1),
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                qty.toString(),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              IconButton(
                onPressed: () => setState(() => qty++),
                icon: const Icon(Icons.add_circle_outline),
              ),
              const Spacer(),
              Text(
                '\$${price.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              cart.add(
                dish,
                qty,
                options: {'size': size, 'extras': extras.toList()},
              );
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Added to cart')));
            },
            child: const Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}
