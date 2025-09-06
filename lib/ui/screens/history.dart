import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/orders_state.dart';

class HistoryScreen extends StatelessWidget {
  static const route = '/history';
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrdersState>().history;
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (_, i) => ListTile(
          title: Text('Order ${orders[i].id}'),
          subtitle: Text(orders[i].status),
        ),
      ),
    );
  }
}
