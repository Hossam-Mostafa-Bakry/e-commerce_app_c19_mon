import 'package:ecommerce_app/core/handler/auth_handler/auth_handler_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthSharedPrefHandlerImp implements AuthHandlerInterface {
  String? _cachedToken;

  @override
  Future<bool> saveToken(String token) async {
    _cachedToken = token;

    final pref = await SharedPreferences.getInstance();
    return await pref.setString(AuthHandlerInterface.authKey, token);
  }

  @override
  Future<String?> getToken() async {
    /// 1- first open
    /// 2- during use app
    ///
    if (_cachedToken != null) {
      return _cachedToken;
    }

    final pref = await SharedPreferences.getInstance();
    _cachedToken = pref.getString(AuthHandlerInterface.authKey);
    return _cachedToken;
  }

  @override
  Future<bool> isAuthenticated() async {

    final token = await getToken();

    /// Logical Comparison Operator
    return (token != null && token.isNotEmpty);
  }

  @override
  Future<void> clearToken() async {

    _cachedToken  = null;
    final pref = await SharedPreferences.getInstance();
    await pref.remove(AuthHandlerInterface.authKey);
  }
}
