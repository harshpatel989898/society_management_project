import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/helpers/responsive_layout.dart';
import '../../core/widgets/app_app_bar.dart';

class NoticeScreen extends StatelessWidget {
  const NoticeScreen({this.showAppBar = true, super.key});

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
                title: 'Notice Board',
                subtitle: 'Society announcements and important updates.',
              ),
              SizedBox(height: AppSizes.lg),
              _NoticeCard(
                title: 'Water Supply Maintenance',
                date: '02 June 2026',
                tag: 'Important',
                description:
                    'Water supply will be unavailable from 10:00 AM to 12:00 PM for tank cleaning.',
              ),
              SizedBox(height: AppSizes.md),
              _NoticeCard(
                title: 'Annual General Meeting',
                date: '08 June 2026',
                tag: 'Event',
                description:
                    'All flat owners are requested to attend the AGM in the clubhouse hall.',
              ),
              SizedBox(height: AppSizes.md),
              _NoticeCard(
                title: 'Security Gate Update',
                date: '12 June 2026',
                tag: 'Security',
                description:
                    'Visitor QR verification will be mandatory at the main gate from next week.',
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
      appBar: const CommonAppBar(title: 'Notice Board'),
      body: SafeArea(child: content),
    );
  }
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({
    required this.title,
    required this.date,
    required this.tag,
    required this.description,
  });

  final String title;
  final String date;
  final String tag;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primary.withValues(alpha: 0.12),
              foregroundColor: AppColors.primary,
              child: const Icon(Icons.campaign_outlined),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      const SizedBox(width: AppSizes.sm),
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(tag),
                        backgroundColor: AppColors.secondary.withValues(
                          alpha: 0.12,
                        ),
                        side: BorderSide.none,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.xs),
                  Text(
                    date,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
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
