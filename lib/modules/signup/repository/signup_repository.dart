abstract class SignupRepository {
  Future<void> signup({required String name, required String email, required String password});
}
