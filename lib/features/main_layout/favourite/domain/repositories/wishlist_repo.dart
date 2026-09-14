import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_action_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_response.dart';

abstract class WishlistRepo {
  Future<ApiResult<WishlistResponse>> getWishlist();
  Future<ApiResult<WishlistActionResponse>> addToWishlist(String productId);
  Future<ApiResult<WishlistActionResponse>> removeFromWishlist(
      String productId);
}
