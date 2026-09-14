import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/repositories/wishlist_repo.dart';

class GetWishlistUseCase {
  final WishlistRepo _wishlistRepo;

  GetWishlistUseCase(this._wishlistRepo);

  Future<ApiResult<WishlistResponse>> execute() async {
    return await _wishlistRepo.getWishlist();
  }
}
