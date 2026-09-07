import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repositories.dart';

/// Clean Arch ---> SOLID Principles
///
/// 1- Single Responsibility Principle
/// 2- Open/Closed Principle
/// 3- Liskov Substitution Principle
/// 4- Interface Segregation Principle
/// 5- Dependency Inversion Principle

class SignInUseCase {
  /// Repository Auth
  ///
  final AuthRepositories _authRepositories;

  SignInUseCase(this._authRepositories);

  Future<ApiResult<bool>> execute({
    required String email,
    required String password,
  }) async {
    return await _authRepositories.signIn(email: email, password: password);
  }
}
