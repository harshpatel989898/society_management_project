import 'package:flutter/foundation.dart';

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

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository(AuthService());

  final AuthRepository _authRepository;

  LoginFormState _loginFormState = const LoginFormState();
  AppUserRole _selectedRole = AppUserRole.resident;
  bool _obscurePassword = true;

  LoginFormState get loginFormState => _loginFormState;
  AppUserRole get selectedRole => _selectedRole;
  bool get obscurePassword => _obscurePassword;

  void updateEmail(String value) {
    _loginFormState = _loginFormState.copyWith(email: value, clearError: true);
    notifyListeners();
  }

  void updatePassword(String value) {
    _loginFormState = _loginFormState.copyWith(
      password: value,
      clearError: true,
    );
    notifyListeners();
  }

  void updateSelectedRole(AppUserRole role) {
    _selectedRole = role;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  Future<bool> submit(AppUserRole role) async {
    if (!_loginFormState.canSubmit) {
      _loginFormState = _loginFormState.copyWith(
        errorMessage: 'Enter a valid email and a password with 6+ characters.',
      );
      notifyListeners();
      return false;
    }

    _loginFormState = _loginFormState.copyWith(
      isLoading: true,
      clearError: true,
    );
    notifyListeners();
    try {
      await _authRepository.loginWithEmail(
        email: _loginFormState.email.trim(),
        password: _loginFormState.password,
        role: role,
      );
      _loginFormState = _loginFormState.copyWith(isLoading: false);
      notifyListeners();
      return true;
    } catch (_) {
      _loginFormState = _loginFormState.copyWith(
        isLoading: false,
        errorMessage: 'Unable to login. Please try again.',
      );
      notifyListeners();
      return false;
    }
  }
}
