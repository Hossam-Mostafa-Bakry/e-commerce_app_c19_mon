import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_action_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/repositories/wishlist_repo.dart';

class RemoveFromWishlistUseCase {
  final WishlistRepo _wishlistRepo;

  RemoveFromWishlistUseCase(this._wishlistRepo);

  Future<ApiResult<WishlistActionResponse>> execute(String productId) async {
    return await _wishlistRepo.removeFromWishlist(productId);
  }
}
