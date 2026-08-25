import 'package:ecommerce_app/features/auth/data/data_source/auth_data_source_interface.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repositories.dart';

class AuthRepositoriesImp implements AuthRepositories {
  final AuthDataSourceInterface _authDataSource;

  AuthRepositoriesImp(this._authDataSource);

  @override
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    return await _authDataSource.signIn(
      email: email,
      password: password,
    );
  }
}
