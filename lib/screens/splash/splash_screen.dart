import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../config/env/app_env.dart';
import '../../config/routes/route_names.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        context.go(RouteNames.login);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.authPurple,
              AppColors.authLavender,
              AppColors.authPink,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.xl),
            child: Column(
              children: [
                const Spacer(flex: 3),
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .22),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: .18),
                    ),
                  ),
                  child: const Icon(
                    Icons.holiday_village_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(height: AppSizes.lg),
                Text(
                  AppEnv.appName,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: AppSizes.sm),
                Text(
                  'Smart management for modern\nresidential societies',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppSizes.xl),
                FilledButton(
                  onPressed: () => context.go(RouteNames.roleSelection),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: .34),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: const Text('Get started'),
                ),
                const SizedBox(height: AppSizes.sm),
                TextButton(
                  onPressed: () => context.go(RouteNames.login),
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  child: const Text.rich(
                    TextSpan(
                      text: 'Already a member? ',
                      children: [
                        TextSpan(
                          text: 'Sign in',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(flex: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    _SplashDot(isActive: true),
                    _SplashDot(),
                    _SplashDot(),
                  ],
                ),
                const SizedBox(height: AppSizes.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashDot extends StatelessWidget {
  const _SplashDot({this.isActive = false});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: isActive ? 26 : 10,
      height: 10,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: isActive ? .95 : .38),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
