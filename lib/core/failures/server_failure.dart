import 'failure.dart';

/// General remote failures
class ServerFailure extends Failure {

  String? error, errorCode, message;

  ServerFailure({
    required super.statusCode,
    super.messageAr,
    super.messageEn,
    this.error,
    this.errorCode,
    this.message,
  });

}
