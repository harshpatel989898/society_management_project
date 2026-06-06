import 'package:flutter/material.dart';

enum AppUserRole { resident, admin, security }

extension AppUserRoleX on AppUserRole {
  String get title {
    switch (this) {
      case AppUserRole.resident:
        return 'Resident';
      case AppUserRole.admin:
        return 'Committee/Admin';
      case AppUserRole.security:
        return 'Watchman/Security';
    }
  }

  String get dashboardTitle {
    switch (this) {
      case AppUserRole.resident:
        return 'Resident Dashboard';
      case AppUserRole.admin:
        return 'Admin Dashboard';
      case AppUserRole.security:
        return 'Security Dashboard';
    }
  }

  IconData get icon {
    switch (this) {
      case AppUserRole.resident:
        return Icons.home_work_outlined;
      case AppUserRole.admin:
        return Icons.admin_panel_settings_outlined;
      case AppUserRole.security:
        return Icons.verified_user_outlined;
    }
  }
}
