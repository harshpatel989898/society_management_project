import '../models/app_user_role.dart';
import '../services/auth/auth_service.dart';

class AuthRepository {
  const AuthRepository(this._authService);

  final AuthService _authService;

  Future<void> loginWithEmail({
    required String email,
    required String password,
    required AppUserRole role,
  }) {
    return _authService.signInWithEmail(
      email: email,
      password: password,
      role: role,
    );
  }

  Future<void> forgotPassword(String email) {
    return _authService.sendPasswordReset(email);
  }
}
