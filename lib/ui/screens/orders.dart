import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/orders_state.dart';

class OrdersScreen extends StatelessWidget {
  static const route = '/orders';
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrdersState>();
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Order'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              children: orders.upcoming
                  .map(
                    (o) => ListTile(
                      title: Text('Order ${o.id}'),
                      subtitle: Text(o.status),
                    ),
                  )
                  .toList(),
            ),
            ListView(
              children: orders.history
                  .map(
                    (o) => ListTile(
                      title: Text('Order ${o.id}'),
                      subtitle: Text(o.status),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
