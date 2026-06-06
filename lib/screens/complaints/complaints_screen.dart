import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/helpers/responsive_layout.dart';
import '../../core/widgets/app_app_bar.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../core/widgets/app_text_field.dart';

class ComplaintsScreen extends StatefulWidget {
  const ComplaintsScreen({this.showAppBar = true, super.key});

  final bool showAppBar;

  @override
  State<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends State<ComplaintsScreen> {
  String _category = 'Water';

  static const _categories = [
    'Water',
    'Lift',
    'Electricity',
    'Security',
    'Cleaning',
  ];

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
                title: 'Complaint Management',
                subtitle: 'Create and track resident complaints.',
              ),
              const SizedBox(height: AppSizes.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 820;
                  final form = _ComplaintForm(
                    category: _category,
                    categories: _categories,
                    onCategoryChanged: (value) {
                      if (value != null) {
                        setState(() => _category = value);
                      }
                    },
                  );
                  if (!isWide) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        form,
                        const SizedBox(height: AppSizes.lg),
                        const _RecentComplaints(),
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: form),
                      const SizedBox(width: AppSizes.lg),
                      const Expanded(flex: 2, child: _RecentComplaints()),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );

    if (!widget.showAppBar) {
      return content;
    }

    return Scaffold(
      appBar: const CommonAppBar(title: 'Complaints'),
      body: SafeArea(child: content),
    );
  }
}

class _ComplaintForm extends StatelessWidget {
  const _ComplaintForm({
    required this.category,
    required this.categories,
    required this.onCategoryChanged,
  });

  final String category;
  final List<String> categories;
  final ValueChanged<String?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Complaint',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSizes.md),
            AppTextField(
              label: 'Complaint Title',
              hintText: 'Enter issue title',
              prefixIcon: Icons.title_outlined,
              textInputAction: TextInputAction.next,
              onChanged: (_) {},
            ),
            const SizedBox(height: AppSizes.md),
            TextField(
              minLines: 4,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Explain the issue',
                prefixIcon: Icon(Icons.notes_outlined),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            DropdownButtonFormField<String>(
              initialValue: category,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: [
                for (final item in categories)
                  DropdownMenuItem(value: item, child: Text(item)),
              ],
              onChanged: onCategoryChanged,
            ),
            const SizedBox(height: AppSizes.md),
            OutlinedButton.icon(
              onPressed: () => AppSnackbar.show(
                context,
                message: 'Image upload picker will open here.',
              ),
              icon: const Icon(Icons.image_outlined),
              label: const Text('Image Upload'),
            ),
            const SizedBox(height: AppSizes.lg),
            AppButton(
              label: 'Submit Complaint',
              icon: Icons.send_outlined,
              onPressed: () => AppSnackbar.show(
                context,
                message: 'Complaint submitted successfully.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentComplaints extends StatelessWidget {
  const _RecentComplaints();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _PanelTitle(title: 'Recent Complaints'),
            SizedBox(height: AppSizes.sm),
            _ComplaintTile(
              title: 'Lift not working',
              category: 'Lift',
              status: 'Pending',
            ),
            Divider(height: 1),
            _ComplaintTile(
              title: 'Water pressure issue',
              category: 'Water',
              status: 'In Review',
            ),
            Divider(height: 1),
            _ComplaintTile(
              title: 'Lobby cleaning required',
              category: 'Cleaning',
              status: 'Resolved',
            ),
          ],
        ),
      ),
    );
  }
}

class _ComplaintTile extends StatelessWidget {
  const _ComplaintTile({
    required this.title,
    required this.category,
    required this.status,
  });

  final String title;
  final String category;
  final String status;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.report_problem_outlined),
      title: Text(title),
      subtitle: Text(category),
      trailing: Text(
        status,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: status == 'Resolved' ? AppColors.success : AppColors.accent,
          fontWeight: FontWeight.w800,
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
