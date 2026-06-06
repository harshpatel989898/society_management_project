import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/auth/role_selection_screen.dart';
import '../../screens/complaints/complaints_screen.dart';
import '../../screens/dashboard/dashboard_screen.dart';
import '../../screens/maintenance/maintenance_screen.dart';
import '../../screens/notice/notice_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/visitors/visitors_screen.dart';
import 'route_names.dart';

final appRouterProvider = Provider<GoRouter>(
  (ref) => GoRouter(
    initialLocation: RouteNames.splash,
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.roleSelection,
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: RouteNames.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RouteNames.maintenance,
        builder: (context, state) => const MaintenanceFeatureScreen(),
      ),
      GoRoute(
        path: RouteNames.complaints,
        builder: (context, state) => const ComplaintsScreen(),
      ),
      GoRoute(
        path: RouteNames.notice,
        builder: (context, state) => const NoticeScreen(),
      ),
      GoRoute(
        path: RouteNames.visitors,
        builder: (context, state) => const VisitorsScreen(),
      ),
    ],
  ),
);
