import 'package:ecommerce_app/features/main_layout/favourite/api/wishlist_api_service.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_action_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_response.dart';

abstract class WishlistDataSourceInterface {
  Future<WishlistResponse> getWishlist();
  Future<WishlistActionResponse> addToWishlist(String productId);
  Future<WishlistActionResponse> removeFromWishlist(String productId);
}

class RemoteWishlistDataSource implements WishlistDataSourceInterface {
  final WishlistApiService _wishlistApiService;

  RemoteWishlistDataSource(this._wishlistApiService);

  @override
  Future<WishlistResponse> getWishlist() async {
    return await _wishlistApiService.getWishlist();
  }

  @override
  Future<WishlistActionResponse> addToWishlist(String productId) async {
    return await _wishlistApiService
        .addToWishlist({"productId": productId});
  }

  @override
  Future<WishlistActionResponse> removeFromWishlist(String productId) async {
    return await _wishlistApiService.removeFromWishlist(productId);
  }
}
