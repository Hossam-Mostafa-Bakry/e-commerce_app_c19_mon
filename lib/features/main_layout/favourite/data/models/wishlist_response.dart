import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_product_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wishlist_response.g.dart';

@JsonSerializable(createToJson: false)
class WishlistResponse {
  final String? status;
  final int? count;
  final List<WishlistProductResponse>? data;

  WishlistResponse({this.status, this.count, this.data});

  factory WishlistResponse.fromJson(Map<String, dynamic> json) =>
      _$WishlistResponseFromJson(json);
}
