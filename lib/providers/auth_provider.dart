
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../models/app_user_role.dart';
import '../repository/auth_repository.dart';
import '../services/auth/auth_service.dart';

class LoginFormState {
  const LoginFormState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.errorMessage,
  });

  final String email;
  final String password;
  final bool isLoading;
  final String? errorMessage;

  bool get canSubmit => email.trim().isNotEmpty && password.length >= 6;

  LoginFormState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(authServiceProvider)),
);

final passwordVisibilityProvider = StateProvider<bool>((ref) => true);

final selectedRoleProvider = StateProvider<AppUserRole>(
  (ref) => AppUserRole.resident,
);

final loginFormProvider = NotifierProvider<LoginFormController, LoginFormState>(
  LoginFormController.new,
);

class LoginFormController extends Notifier<LoginFormState> {
  @override
  LoginFormState build() => const LoginFormState();

  void updateEmail(String value) {
    state = state.copyWith(email: value, clearError: true);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value, clearError: true);
  }

  Future<bool> submit(AppUserRole role) async {
    if (!state.canSubmit) {
      state = state.copyWith(
        errorMessage: 'Enter a valid email and a password with 6+ characters.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      await ref
          .read(authRepositoryProvider)
          .loginWithEmail(
            email: state.email.trim(),
            password: state.password,
            role: role,
          );
      state = state.copyWith(isLoading: false);
      return true;
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to login. Please try again.',
      );
      return false;
    }
  }
}
