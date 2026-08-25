import 'package:ecommerce_app/features/auth/data/data_source/auth_data_source_interface.dart';

class RemoteAuthDataSource implements AuthDataSourceInterface {
  @override
  Future<void> forgetPassword(
      {required String email, required String password}) {
    // TODO: implement forgetPassword
    throw UnimplementedError();
  }

  @override
  Future<void> signIn({required String email, required String password}) {
    // TODO: implement signIn
    throw UnimplementedError();
  }

  @override
  Future<void> signUp({required String email, required String password}) {
    // TODO: implement signUp
    throw UnimplementedError();
  }
}
