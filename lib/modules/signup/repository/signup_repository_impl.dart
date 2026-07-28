import '../../../core/preferences/app_preferences.dart';
import 'signup_repository.dart';

// Mock implementation — PokeAPI needs no real backend, so this accepts any
// validated name/email/password and just persists a local session marker,
// mirroring LoginRepositoryImpl. Swap for a real API-backed implementation
// without touching the controller if a real backend arrives.
class SignupRepositoryImpl implements SignupRepository {
  @override
  Future<void> signup({required String name, required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    AppPreferences.setApiToken('mock-session-token');
  }
}
