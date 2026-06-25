import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/helpers/responsive_layout.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../models/app_user_role.dart';
import '../../providers/auth_provider.dart';
import '../../providers/dashboard_provider.dart';
import '../complaints/complaints_screen.dart';
import '../maintenance/maintenance_screen.dart';
import '../notice/notice_screen.dart';
import '../visitors/visitors_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.watch<DashboardProvider>().selectedTabIndex;
    final role = context.watch<AuthProvider>().selectedRole;

    return Scaffold(
      appBar: CommonAppBar(title: role.dashboardTitle),
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _DashboardHome(role: role),
            const MaintenanceFeatureScreen(showAppBar: false),
            const ComplaintsScreen(showAppBar: false),
            const NoticeScreen(showAppBar: false),
            const VisitorsScreen(showAppBar: false),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          context.read<DashboardProvider>().updateSelectedTab(index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Bills',
          ),
          NavigationDestination(
            icon: Icon(Icons.report_problem_outlined),
            selectedIcon: Icon(Icons.report_problem),
            label: 'Complaints',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign),
            label: 'Notice',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_add_alt_outlined),
            selectedIcon: Icon(Icons.person_add_alt),
            label: 'Visitors',
          ),
        ],
      ),
    );
  }
}

class _DashboardHome extends StatelessWidget {
  const _DashboardHome({required this.role});

  final AppUserRole role;

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<DashboardProvider>().residentStats;
    final actions = _actionsForRole(role);

    return SingleChildScrollView(
      padding: ResponsiveLayout.pagePadding(context),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: ResponsiveLayout.maxContentWidth(context),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _WelcomePanel(role: role),
              const SizedBox(height: AppSizes.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 900
                      ? 4
                      : constraints.maxWidth >= 560
                      ? 2
                      : 1;
                  return GridView.count(
                    crossAxisCount: columns,
                    mainAxisSpacing: AppSizes.md,
                    crossAxisSpacing: AppSizes.md,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: columns == 1 ? 3.2 : 1.9,
                    children: [for (final stat in stats) _StatCard(stat: stat)],
                  );
                },
              ),
              const SizedBox(height: AppSizes.lg),
              Text(
                'Quick actions',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: AppSizes.md),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 900
                      ? 3
                      : constraints.maxWidth >= 560
                      ? 2
                      : 1;
                  return GridView.count(
                    crossAxisCount: columns,
                    mainAxisSpacing: AppSizes.md,
                    crossAxisSpacing: AppSizes.md,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: columns == 1 ? 4.2 : 2.8,
                    children: [
                      for (final action in actions) _ActionTile(action: action),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<_DashboardAction> _actionsForRole(AppUserRole role) {
    switch (role) {
      case AppUserRole.resident:
        return const [
          _DashboardAction(
            'Pay maintenance',
            Icons.payments_outlined,
            AppColors.primary,
            1,
          ),
          _DashboardAction(
            'Raise complaint',
            Icons.add_comment_outlined,
            AppColors.secondary,
            2,
          ),
          _DashboardAction(
            'Add visitor',
            Icons.person_add_alt_outlined,
            AppColors.accent,
            4,
          ),
        ];
      case AppUserRole.admin:
        return const [
          _DashboardAction(
            'Manage residents',
            Icons.groups_outlined,
            AppColors.primary,
            4,
          ),
          _DashboardAction(
            'Generate bills',
            Icons.request_quote_outlined,
            AppColors.secondary,
            1,
          ),
          _DashboardAction(
            'Create notice',
            Icons.campaign_outlined,
            AppColors.accent,
            3,
          ),
        ];
      case AppUserRole.security:
        return const [
          _DashboardAction(
            'Visitor entry',
            Icons.badge_outlined,
            AppColors.primary,
            4,
          ),
          _DashboardAction(
            'QR verification',
            Icons.qr_code_scanner_outlined,
            AppColors.secondary,
            4,
          ),
          _DashboardAction(
            'Security logs',
            Icons.fact_check_outlined,
            AppColors.accent,
            4,
          ),
        ];
    }
  }
}

class _WelcomePanel extends StatelessWidget {
  const _WelcomePanel({required this.role});

  final AppUserRole role;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role.title,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSizes.sm),
                Text(
                  'Everything your society needs, organized in one place.',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.md),
          Icon(role.icon, color: Colors.white, size: 42),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});

  final DashboardStat stat;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              stat.value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSizes.xs),
            Text(
              stat.label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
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

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.action});

  final _DashboardAction action;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radius),
        onTap: () {
          context.read<DashboardProvider>().updateSelectedTab(
            action.targetTabIndex,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: action.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                ),
                child: Icon(action.icon, color: action.color),
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Text(
                  action.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardAction {
  const _DashboardAction(
    this.title,
    this.icon,
    this.color,
    this.targetTabIndex,
  );

  final String title;
  final IconData icon;
  final Color color;
  final int targetTabIndex;
}
