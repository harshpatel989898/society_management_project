import 'package:flutter/material.dart';

import '../core/constants/app_sizes.dart';
import '../core/widgets/app_app_bar.dart';

class PersonDetils extends StatelessWidget {
  const PersonDetils({super.key});

  @override
  Widget build(BuildContext context) {
    const details = {
      'Full Name': 'Harsh Patel',
      'Email': 'harshpatel@gmail.com',
      'Mobile': '+91 98765 43210',
      'Address': 'Ahmedabad, Gujarat',
    };

    return Scaffold(
      appBar: const CommonAppBar(title: 'Person Details'),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.md),
        children: [
          const CircleAvatar(
            radius: 44,
            child: Icon(Icons.person_outline, size: 42),
          ),
          const SizedBox(height: AppSizes.lg),
          for (final entry in details.entries)
            Card(
              child: ListTile(
                title: Text(entry.key),
                subtitle: Text(entry.value),
              ),
            ),
        ],
      ),
    );
  }
}
