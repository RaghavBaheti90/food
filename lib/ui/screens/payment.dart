import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  static const route = '/payment';
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(decoration: InputDecoration(labelText: 'Cardholder')),
          const TextField(decoration: InputDecoration(labelText: 'Number')),
          const TextField(decoration: InputDecoration(labelText: 'Expiry')),
          const TextField(decoration: InputDecoration(labelText: 'CVC')),
          const SizedBox(height: 16),
          FilledButton(onPressed: () {}, child: const Text('Add Card')),
        ],
      ),
    );
  }
}
