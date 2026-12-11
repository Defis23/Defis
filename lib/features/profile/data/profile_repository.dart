
import '../../../models/user_model.dart';
import '../../../services/auth_service.dart';

class ProfileRepository {
  final AuthService authService;

  ProfileRepository({AuthService? authService})
      : authService = authService ?? AuthService();

  UserModel? get currentUser {
    final user = authService.currentUser;

    if (user == null) return null;

    final email = user.email ?? '';
    final displayName = user.displayName?.trim();

    return UserModel(
      name: displayName != null && displayName.isNotEmpty
          ? displayName
          : email.isNotEmpty
              ? email.split('@').first
              : 'ROBSPACE Member',
      email: email.isNotEmpty ? email : 'Email belum tersedia',
    );
  }

  Future<void> logout() async {
    await authService.logout();
  }
}
