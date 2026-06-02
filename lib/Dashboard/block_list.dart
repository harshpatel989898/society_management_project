import 'package:flutter/material.dart';

import '../core/constants/app_sizes.dart';
import '../core/widgets/app_app_bar.dart';

class BlockList extends StatelessWidget {
  const BlockList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'Block'),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSizes.md),
        itemCount: 6,
        separatorBuilder: (context, index) =>
            const SizedBox(height: AppSizes.sm),
        itemBuilder: (context, index) {
          final flatNumber = 101 + index;
          return Card(
            child: ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text('Flat A-$flatNumber'),
              subtitle: const Text('Resident profile placeholder'),
              trailing: const Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}
