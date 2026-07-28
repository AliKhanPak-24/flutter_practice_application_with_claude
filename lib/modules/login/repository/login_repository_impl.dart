import '../../../core/preferences/app_preferences.dart';
import 'login_repository.dart';

// Mock implementation — PokeAPI needs no real credentials, so this accepts
// any non-empty email/password and just persists a local session marker.
// Swap this for a real API-backed implementation without touching the
// controller if/when a real auth backend is introduced.
class LoginRepositoryImpl implements LoginRepository {
  @override
  Future<void> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    AppPreferences.setApiToken('mock-session-token');
  }

  @override
  bool get isLoggedIn {
    final token = AppPreferences.getApiToken;
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> logout() async {
    AppPreferences.removeApiToken();
  }
}
