import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/checkout.dart';
import 'package:provider/provider.dart';
import '../../state/cart_state.dart';
import '../../core/router.dart';

class CartScreen extends StatelessWidget {
  static const route = '/cart';
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();
    final codeCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...cart.lines.asMap().entries.map((e) {
            final i = e.key;
            final l = e.value;
            return ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${l.dish.title} x${l.qty}'),
              subtitle: Text(l.options == null ? '-' : l.options.toString()),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => cart.updateQty(i, l.qty - 1),
                    icon: const Icon(Icons.remove),
                  ),
                  IconButton(
                    onPressed: () => cart.updateQty(i, l.qty + 1),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            );
          }),
          const Divider(),
          TextField(
            controller: codeCtrl,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.confirmation_number),
              hintText: 'Enter promo code',
            ),
            onSubmitted: (v) {
              final ok = cart.applyCoupon(v.trim());
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(ok ? 'Coupon applied' : 'Invalid code')),
              );
            },
          ),
          const SizedBox(height: 12),
          _Row('Subtotal', cart.subtotal),
          _Row('Discount', -cart.discount),
          _Row('Delivery', cart.delivery),
          _Row('Service Fee', cart.serviceFee),
          _Row('Tax', cart.tax),
          const Divider(),
          _Row('Total', cart.total, isBold: true),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: cart.lines.isEmpty
                ? null
                : () => Navigator.of(context).pushNamed(CheckoutScreen.route),
            child: const Text('Checkout'),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final double value;
  final bool isBold;
  const _Row(this.label, this.value, {this.isBold = false});
  @override
  Widget build(BuildContext context) {
    final style = isBold
        ? Theme.of(context).textTheme.headlineMedium
        : Theme.of(context).textTheme.titleMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(label),
          const Spacer(),
          Text('\$${value.toStringAsFixed(2)}', style: style),
        ],
      ),
    );
  }
}
