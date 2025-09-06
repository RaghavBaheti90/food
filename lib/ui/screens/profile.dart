import 'package:flutter/material.dart';
import 'package:food_demo/ui/screens/edit_profile.dart';
import 'package:food_demo/ui/screens/orders.dart';
import 'package:food_demo/ui/screens/payment.dart';
import 'package:provider/provider.dart';
import '../../state/profile_state.dart';
import '../../core/router.dart';

class ProfileScreen extends StatelessWidget {
  static const route = '/profile';
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ProfileState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CircleAvatar(
            radius: 36,
            backgroundImage: const AssetImage('assets/users/amy.png'),
          ),
          const SizedBox(height: 12),
          Text(
            'Hi there ${p.fullName}!',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('Payment Details'),
            onTap: () => Navigator.of(context).pushNamed(PaymentScreen.route),
          ),
          ListTile(
            title: const Text('My Orders'),
            onTap: () => Navigator.of(context).pushNamed(OrdersScreen.route),
          ),
          ListTile(title: const Text('Notifications'), onTap: () {}),
          ListTile(title: const Text('About us'), onTap: () {}),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(EditProfileScreen.route),
            child: const Text('Edit Profile'),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () {}, child: const Text('Log Out')),
        ],
      ),
    );
  }
}
