import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  static const route = '/edit_profile';
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.read<ProfileState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: name..text = p.fullName,
            decoration: const InputDecoration(labelText: 'Full name'),
          ),
          TextField(
            controller: email..text = p.email,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          TextField(
            controller: phone..text = p.phone,
            decoration: const InputDecoration(labelText: 'Phone'),
          ),
          TextField(
            controller: address..text = p.address,
            decoration: const InputDecoration(labelText: 'Address'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              p.update(
                name: name.text,
                em: email.text,
                ph: phone.text,
                ad: address.text,
              );
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
