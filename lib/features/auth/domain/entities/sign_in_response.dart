import 'package:json_annotation/json_annotation.dart';

part 'sign_in_response.g.dart';

@JsonSerializable(createToJson: false)
class SignInResponse {
  final String? message;
  final String? token;

  SignInResponse({
    required this.message,
    required this.token,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) =>
      _$SignInResponseFromJson(json);

}

