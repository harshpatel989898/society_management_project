import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/helpers/responsive_layout.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_snackbar.dart';

class MaintenanceFeatureScreen extends StatelessWidget {
  const MaintenanceFeatureScreen({this.showAppBar = true, super.key});

  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      padding: ResponsiveLayout.pagePadding(context),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: ResponsiveLayout.maxContentWidth(context),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTitle(
                title: 'Maintenance',
                subtitle: 'Monthly dues, payments, receipts, and history.',
              ),
              SizedBox(height: AppSizes.lg),
              _MaintenanceSummary(),
              SizedBox(height: AppSizes.lg),
              _MaintenanceList(),
              SizedBox(height: AppSizes.lg),
              _PaymentHistory(),
            ],
          ),
        ),
      ),
    );

    if (!showAppBar) {
      return content;
    }

    return Scaffold(
      appBar: const CommonAppBar(title: 'Maintenance'),
      body: SafeArea(child: content),
    );
  }
}

class _MaintenanceSummary extends StatelessWidget {
  const _MaintenanceSummary();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final paymentButton = AppButton(
          label: 'Online Payment',
          icon: Icons.payments_outlined,
          onPressed: () => AppSnackbar.show(
            context,
            message: 'Online payment flow will open here.',
          ),
        );

        if (constraints.maxWidth < 720) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _AmountCard(
                title: 'June 2026 Due',
                amount: '\u20B92,500',
                status: 'Pending',
                icon: Icons.receipt_long_outlined,
                color: AppColors.accent,
              ),
              const SizedBox(height: AppSizes.md),
              paymentButton,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Expanded(
              flex: 2,
              child: _AmountCard(
                title: 'June 2026 Due',
                amount: '\u20B92,500',
                status: 'Pending',
                icon: Icons.receipt_long_outlined,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(child: paymentButton),
          ],
        );
      },
    );
  }
}

class _MaintenanceList extends StatelessWidget {
  const _MaintenanceList();

  static const _items = [
    _MaintenanceItem('May 2026', '\u20B92500', 'Paid'),
    _MaintenanceItem('June 2026', '\u20B92500', 'Pending'),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Maintenance List',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSizes.md),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingTextStyle: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
                columns: const [
                  DataColumn(label: Text('Month')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Receipt')),
                ],
                rows: [
                  for (final item in _items)
                    DataRow(
                      cells: [
                        DataCell(Text(item.month)),
                        DataCell(Text(item.amount)),
                        DataCell(_StatusChip(label: item.status)),
                        DataCell(
                          TextButton.icon(
                            onPressed: item.status == 'Paid'
                                ? () => AppSnackbar.show(
                                    context,
                                    message: 'Receipt PDF downloaded.',
                                  )
                                : null,
                            icon: const Icon(Icons.download_outlined),
                            label: const Text('PDF'),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentHistory extends StatelessWidget {
  const _PaymentHistory();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _PanelTitle(title: 'Payment History'),
            SizedBox(height: AppSizes.sm),
            _HistoryTile(
              title: 'May 2026 maintenance paid',
              subtitle: 'Paid online on 12 May 2026',
              amount: '\u20B92,500',
            ),
            Divider(height: 1),
            _HistoryTile(
              title: 'April 2026 maintenance paid',
              subtitle: 'Receipt generated',
              amount: '\u20B92,500',
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({
    required this.title,
    required this.amount,
    required this.status,
    required this.icon,
    required this.color,
  });

  final String title;
  final String amount;
  final String status;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.12),
              foregroundColor: color,
              child: Icon(icon),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Text(
                    amount,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            _StatusChip(label: status),
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.title,
    required this.subtitle,
    required this.amount,
  });

  final String title;
  final String subtitle;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.history_outlined),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Text(
        amount,
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isPaid = label == 'Paid';
    final color = isPaid ? AppColors.success : AppColors.accent;
    return Chip(
      visualDensity: VisualDensity.compact,
      label: Text(label),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w700),
      backgroundColor: color.withValues(alpha: 0.12),
      side: BorderSide.none,
    );
  }
}

class _PanelTitle extends StatelessWidget {
  const _PanelTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          subtitle,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _MaintenanceItem {
  const _MaintenanceItem(this.month, this.amount, this.status);

  final String month;
  final String amount;
  final String status;
}
