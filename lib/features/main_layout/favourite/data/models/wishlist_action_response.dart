import 'package:json_annotation/json_annotation.dart';

part 'wishlist_action_response.g.dart';

@JsonSerializable(createToJson: false)
class WishlistActionResponse {
  final String? status;
  final String? message;
  final List<String>? data;

  WishlistActionResponse({this.status, this.message, this.data});

  factory WishlistActionResponse.fromJson(Map<String, dynamic> json) =>
      _$WishlistActionResponseFromJson(json);
}
