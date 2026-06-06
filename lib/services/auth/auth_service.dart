import '../../models/app_user_role.dart';

class AuthService {
  Future<void> signInWithEmail({
    required String email,
    required String password,
    required AppUserRole role,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }

  Future<void> sendPasswordReset(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
  }

  Future<void> signInWithOtp({
    required String phoneNumber,
    required AppUserRole role,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
  }
}
