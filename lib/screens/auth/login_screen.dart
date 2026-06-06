import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../config/routes/route_names.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/helpers/responsive_layout.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../core/widgets/app_text_field.dart';
import '../../models/app_user_role.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = ref.watch(loginFormProvider);
    final role = ref.watch(selectedRoleProvider);
    final obscurePassword = ref.watch(passwordVisibilityProvider);

    ref.listen<LoginFormState>(loginFormProvider, (previous, next) {
      final message = next.errorMessage;
      if (message != null && message != previous?.errorMessage) {
        AppSnackbar.show(context, message: message, isError: true);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: ResponsiveLayout.pagePadding(context),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.apartment_outlined,
                    color: AppColors.primary,
                    size: ResponsiveLayout.isMobile(context) ? 44 : 56,
                  ),
                  const SizedBox(height: AppSizes.lg),
                  Text(
                    'Welcome back',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSizes.sm),
                  Text(
                    'Login with your society account to continue.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xl),
                  _RoleSummary(role: role),
                  const SizedBox(height: AppSizes.md),
                  AppTextField(
                    label: 'Email',
                    hintText: 'resident@society.com',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onChanged: ref.read(loginFormProvider.notifier).updateEmail,
                  ),
                  const SizedBox(height: AppSizes.md),
                  TextField(
                    obscureText: obscurePassword,
                    onChanged: ref
                        .read(loginFormProvider.notifier)
                        .updatePassword,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        tooltip: obscurePassword
                            ? 'Show password'
                            : 'Hide password',
                        onPressed: () {
                          ref.read(passwordVisibilityProvider.notifier).state =
                              !obscurePassword;
                        },
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        AppSnackbar.show(
                          context,
                          message: 'Forgot password flow is ready to connect.',
                        );
                      },
                      child: const Text('Forgot password?'),
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  AppButton(
                    label: 'Login',
                    icon: Icons.login_outlined,
                    isLoading: loginState.isLoading,
                    onPressed: loginState.canSubmit
                        ? () async {
                            final success = await ref
                                .read(loginFormProvider.notifier)
                                .submit(role);
                            if (success && context.mounted) {
                              context.go(RouteNames.dashboard);
                            }
                          }
                        : null,
                  ),
                  const SizedBox(height: AppSizes.md),
                  OutlinedButton.icon(
                    onPressed: () => context.go(RouteNames.roleSelection),
                    icon: const Icon(Icons.manage_accounts_outlined),
                    label: const Text('Change role'),
                  ),
                  const SizedBox(height: AppSizes.lg),
                  TextButton.icon(
                    onPressed: () {
                      AppSnackbar.show(
                        context,
                        message: 'OTP login is ready for Firebase wiring.',
                      );
                    },
                    icon: const Icon(Icons.phone_android_outlined),
                    label: const Text('Login with mobile OTP'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleSummary extends StatelessWidget {
  const _RoleSummary({required this.role});

  final AppUserRole role;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Row(
          children: [
            Icon(role.icon, color: AppColors.primary),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Text(
                role.title,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
