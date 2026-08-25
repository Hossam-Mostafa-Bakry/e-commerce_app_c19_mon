abstract class AuthDataSourceInterface {
  Future<void> signIn({required String email, required String password});

  Future<void> signUp({required String email, required String password});

  Future<void> forgetPassword(
      {required String email, required String password});
}
