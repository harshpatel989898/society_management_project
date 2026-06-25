import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../config/routes/route_names.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../models/app_user_role.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? _lastErrorMessage;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final loginState = authProvider.loginFormState;
    final role = authProvider.selectedRole;
    final obscurePassword = authProvider.obscurePassword;

    final message = loginState.errorMessage;
    if (message != null && message != _lastErrorMessage) {
      _lastErrorMessage = message;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          AppSnackbar.show(context, message: message, isError: true);
        }
      });
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                _LoginHeader(selectedRole: role),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(28, 26, 28, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _AuthTextField(
                          hintText: 'Email address',
                          icon: Icons.alternate_email_rounded,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          onChanged: context.read<AuthProvider>().updateEmail,
                        ),
                        const SizedBox(height: AppSizes.md),
                        _AuthTextField(
                          hintText: 'Password',
                          icon: Icons.lock_rounded,
                          obscureText: obscurePassword,
                          textInputAction: TextInputAction.done,
                          onChanged: context
                              .read<AuthProvider>()
                              .updatePassword,
                          suffixIcon: IconButton(
                            tooltip: obscurePassword
                                ? 'Show password'
                                : 'Hide password',
                            onPressed: () {
                              context
                                  .read<AuthProvider>()
                                  .togglePasswordVisibility();
                            },
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.textSecondary,
                              size: 20,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              AppSnackbar.show(
                                context,
                                message:
                                    'Forgot password flow is ready to connect.',
                              );
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.authPink,
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            child: const Text('Forgot password?'),
                          ),
                        ),
                        const SizedBox(height: AppSizes.sm),
                        _GradientButton(
                          label: 'Sign in',
                          icon: Icons.arrow_forward_rounded,
                          isLoading: loginState.isLoading,
                          colors: const [
                            AppColors.authPink,
                            AppColors.authCoral,
                          ],
                          onPressed: loginState.canSubmit
                              ? () async {
                                  final success = await context
                                      .read<AuthProvider>()
                                      .submit(role);
                                  if (success && context.mounted) {
                                    context.go(RouteNames.dashboard);
                                  }
                                }
                              : null,
                        ),
                        const SizedBox(height: AppSizes.lg),
                        const _DividerLabel(label: 'or continue with'),
                        const SizedBox(height: AppSizes.md),
                        Row(
                          children: [
                            Expanded(
                              child: _SocialButton(
                                label: 'G',
                                onPressed: () {
                                  AppSnackbar.show(
                                    context,
                                    message:
                                        'Google sign in is ready for Firebase wiring.',
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: AppSizes.sm),
                            Expanded(
                              child: _SocialButton(
                                icon: Icons.phone_iphone_rounded,
                                onPressed: () {
                                  AppSnackbar.show(
                                    context,
                                    message:
                                        'OTP login is ready for Firebase wiring.',
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.md),
                        TextButton(
                          onPressed: () => context.go(RouteNames.roleSelection),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.authPink,
                          ),
                          child: const Text.rich(
                            TextSpan(
                              text: 'New here? ',
                              style: TextStyle(color: AppColors.textSecondary),
                              children: [
                                TextSpan(
                                  text: 'Create account',
                                  style: TextStyle(
                                    color: AppColors.authPink,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader({required this.selectedRole});

  final AppUserRole selectedRole;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 26, 28, 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.authPink, AppColors.authCoral],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _MockStatusBar(),
          const SizedBox(height: AppSizes.md),
          Text(
            'Welcome back',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Sign in to your account',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSizes.md),
          Wrap(
            spacing: AppSizes.sm,
            runSpacing: AppSizes.sm,
            children: [
              for (final role in AppUserRole.values)
                _RoleChip(
                  role: role,
                  isSelected: role == selectedRole,
                  onTap: () {
                    context.read<AuthProvider>().updateSelectedRole(role);
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoleChip extends StatelessWidget {
  const _RoleChip({
    required this.role,
    required this.isSelected,
    required this.onTap,
  });

  final AppUserRole role;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: isSelected,
      showCheckmark: false,
      label: Text(role.shortTitle),
      onSelected: (_) => onTap(),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.authPink : Colors.white,
        fontWeight: FontWeight.w800,
      ),
      selectedColor: Colors.white,
      backgroundColor: Colors.white.withValues(alpha: .22),
      side: BorderSide(color: Colors.white.withValues(alpha: .32)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class _AuthTextField extends StatelessWidget {
  const _AuthTextField({
    required this.hintText,
    required this.icon,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.suffixIcon,
  });

  final String hintText;
  final IconData icon;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xFFA2AEC6)),
        prefixIcon: Icon(icon, color: AppColors.authPurple, size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.md,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE8ECF5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.authPink, width: 1.5),
        ),
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({
    required this.label,
    required this.colors,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final List<Color> colors;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: enabled
              ? colors
              : const [Color(0xFFD8DDEB), Color(0xFFD8DDEB)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: isLoading
            ? const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 4),
                    Icon(icon, color: Colors.white, size: 18),
                  ],
                ],
              ),
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFE8ECF5))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
        ),
        const Expanded(child: Divider(color: Color(0xFFE8ECF5))),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.onPressed, this.label, this.icon});

  final VoidCallback onPressed;
  final String? label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFF3F4FF),
        foregroundColor: AppColors.textPrimary,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: label != null
          ? Text(
              label!,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500),
            )
          : Icon(icon, color: AppColors.authPurple),
    );
  }
}

class _MockStatusBar extends StatelessWidget {
  const _MockStatusBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          '9:41',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        const Spacer(),
        for (var i = 0; i < 3; i++)
          Container(
            width: 5,
            height: 5,
            margin: const EdgeInsets.only(left: 3),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}

extension _AuthRoleTitle on AppUserRole {
  String get shortTitle {
    switch (this) {
      case AppUserRole.resident:
        return 'Resident';
      case AppUserRole.admin:
        return 'Committee';
      case AppUserRole.security:
        return 'Watchman';
    }
  }
}
