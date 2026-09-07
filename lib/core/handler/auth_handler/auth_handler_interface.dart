abstract class AuthHandlerInterface {

  static const String  authKey = 'auth_token';
  /// After Success Login
  ///
  Future<bool> saveToken(String token);

  /// when open the app
  ///
  Future<String?> getToken();

  /// After Success Logout
  ///
  Future<void> clearToken();

  /// Use It To check if user is authenticated
  Future<void> isAuthenticated();
}
