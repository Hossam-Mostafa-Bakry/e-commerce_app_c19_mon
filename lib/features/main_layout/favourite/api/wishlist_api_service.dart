import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/end_points.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_action_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_response.dart';
import 'package:retrofit/retrofit.dart';

part 'wishlist_api_service.g.dart';

@RestApi()
abstract class WishlistApiService {
  factory WishlistApiService(Dio dio) = _WishlistApiService;

  @GET(EndPoints.wishlist)
  Future<WishlistResponse> getWishlist();

  @POST(EndPoints.wishlist)
  Future<WishlistActionResponse> addToWishlist(
      @Body() Map<String, dynamic> body);

  @DELETE("${EndPoints.wishlist}/{productId}")
  Future<WishlistActionResponse> removeFromWishlist(
      @Path("productId") String productId);
}
