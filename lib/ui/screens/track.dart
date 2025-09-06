import 'package:flutter/material.dart';

class TrackScreen extends StatelessWidget {
  static const route = '/track';
  final String? orderId;
  const TrackScreen({super.key, this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Track your Delivery')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(leading: Icon(Icons.check), title: Text('Order Confirmed')),
          ListTile(
            leading: Icon(Icons.watch_later),
            title: Text('Order in Progress'),
          ),
          ListTile(
            leading: Icon(Icons.map),
            title: Text('Delivery on the Way'),
          ),
        ],
      ),
    );
  }
}
