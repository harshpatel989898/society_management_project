import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/helpers/responsive_layout.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../core/widgets/app_text_field.dart';

class VisitorsScreen extends StatelessWidget {
  const VisitorsScreen({this.showAppBar = true, super.key});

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionTitle(
                title: 'Visitor Management',
                subtitle: 'Manage visitor entries, QR access, and history.',
              ),
              const SizedBox(height: AppSizes.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 820;
                  if (!isWide) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _VisitorEntryForm(),
                        SizedBox(height: AppSizes.lg),
                        _VisitorTools(),
                      ],
                    );
                  }
                  return const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: _VisitorEntryForm()),
                      SizedBox(width: AppSizes.lg),
                      Expanded(flex: 2, child: _VisitorTools()),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );

    if (!showAppBar) {
      return content;
    }

    return Scaffold(
      appBar: const CommonAppBar(title: 'Visitors'),
      body: SafeArea(child: content),
    );
  }
}

class _VisitorEntryForm extends StatelessWidget {
  const _VisitorEntryForm();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Visitor Entry',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSizes.md),
            AppTextField(
              label: 'Visitor Name',
              prefixIcon: Icons.person_outline,
              textInputAction: TextInputAction.next,
              onChanged: (_) {},
            ),
            const SizedBox(height: AppSizes.md),
            AppTextField(
              label: 'Mobile Number',
              prefixIcon: Icons.call_outlined,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              onChanged: (_) {},
            ),
            const SizedBox(height: AppSizes.md),
            AppTextField(
              label: 'Vehicle Number',
              prefixIcon: Icons.directions_car_outlined,
              textInputAction: TextInputAction.next,
              onChanged: (_) {},
            ),
            const SizedBox(height: AppSizes.md),
            AppTextField(
              label: 'Purpose',
              prefixIcon: Icons.assignment_outlined,
              textInputAction: TextInputAction.done,
              onChanged: (_) {},
            ),
            const SizedBox(height: AppSizes.lg),
            AppButton(
              label: 'Create QR Entry',
              icon: Icons.qr_code_2_outlined,
              onPressed: () => AppSnackbar.show(
                context,
                message: 'Visitor QR entry generated.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitorTools extends StatelessWidget {
  const _VisitorTools();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _QrEntryCard(),
        SizedBox(height: AppSizes.md),
        _VisitorHistory(),
      ],
    );
  }
}

class _QrEntryCard extends StatelessWidget {
  const _QrEntryCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'QR Code Entry',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSizes.md),
            Center(
              child: Container(
                width: 132,
                height: 132,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                ),
                child: const Icon(
                  Icons.qr_code_2_outlined,
                  size: 86,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              'Share QR with security for faster gate approval.',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitorHistory extends StatelessWidget {
  const _VisitorHistory();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _PanelTitle(title: 'Visitor History'),
            SizedBox(height: AppSizes.sm),
            _VisitorTile(
              name: 'Amit Shah',
              purpose: 'Guest visit',
              time: 'Today, 10:30 AM',
            ),
            Divider(height: 1),
            _VisitorTile(
              name: 'Prime Delivery',
              purpose: 'Parcel',
              time: 'Yesterday, 06:45 PM',
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitorTile extends StatelessWidget {
  const _VisitorTile({
    required this.name,
    required this.purpose,
    required this.time,
  });

  final String name;
  final String purpose;
  final String time;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.badge_outlined),
      title: Text(name),
      subtitle: Text(purpose),
      trailing: Text(
        time,
        textAlign: TextAlign.end,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w700,
        ),
      ),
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
