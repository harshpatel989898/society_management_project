import 'package:flutter/material.dart';

import '../core/constants/app_sizes.dart';
import '../core/widgets/app_app_bar.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const bills = [
      ('Flat A-101', 'Rs 5000', 'Paid'),
      ('Flat A-102', 'Rs 4500', 'Pending'),
      ('Flat B-201', 'Rs 6000', 'Paid'),
      ('Flat B-202', 'Rs 4000', 'Pending'),
    ];

    return Scaffold(
      appBar: const CommonAppBar(title: 'Maintenance'),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSizes.md),
        itemCount: bills.length,
        separatorBuilder: (context, index) =>
            const SizedBox(height: AppSizes.sm),
        itemBuilder: (context, index) {
          final bill = bills[index];
          final isPaid = bill.$3 == 'Paid';
          return Card(
            child: ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text(bill.$1),
              subtitle: Text('Amount: ${bill.$2}'),
              trailing: Text(
                bill.$3,
                style: TextStyle(
                  color: isPaid ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
