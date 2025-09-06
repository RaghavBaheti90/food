import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/success.dart';
import '../../core/router.dart';

class CheckoutScreen extends StatelessWidget {
  static const route = '/checkout';
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Deliver to', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const _AddressForm(),
          const SizedBox(height: 16),
          Text(
            'Payment Methods',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const _PaymentMethods(),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(SuccessScreen.route),
            child: const Text('Send Order'),
          ),
        ],
      ),
    );
  }
}

class _AddressForm extends StatelessWidget {
  const _AddressForm();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        TextField(decoration: InputDecoration(labelText: 'Name')),
        TextField(decoration: InputDecoration(labelText: 'Phone')),
        TextField(decoration: InputDecoration(labelText: 'Address Line 1')),
        TextField(decoration: InputDecoration(labelText: 'Address Line 2')),
        TextField(decoration: InputDecoration(labelText: 'City')),
        TextField(decoration: InputDecoration(labelText: 'ZIP')),
      ],
    );
  }
}

class _PaymentMethods extends StatefulWidget {
  const _PaymentMethods();
  @override
  State<_PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<_PaymentMethods> {
  String selected = 'visa_ending_4242';
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RadioListTile(
          value: 'visa_ending_4242',
          groupValue: selected,
          onChanged: (v) => setState(() => selected = v!),
          title: const Text('VISA •••• 4242'),
        ),
        RadioListTile(
          value: 'cod',
          groupValue: selected,
          onChanged: (v) => setState(() => selected = v!),
          title: const Text('Cash'),
        ),
      ],
    );
  }
}
