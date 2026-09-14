import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/failures/server_failure.dart';
import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/data_source/wishlist_data_source.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_action_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/wishlist_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/repositories/wishlist_repo.dart';

class WishlistRepoImp implements WishlistRepo {
  final WishlistDataSourceInterface _wishlistDataSource;

  WishlistRepoImp(this._wishlistDataSource);

  @override
  Future<ApiResult<WishlistResponse>> getWishlist() async {
    try {
      final response = await _wishlistDataSource.getWishlist();
      return ApiResult.success(data: response);
    } on DioException catch (error) {
      final exception = ServerFailure(
        statusCode: error.response?.statusCode?.toString() ?? '0',
        message: error.response?.data['message'] ?? 'Something went wrong',
      );
      return ApiResult.failure(exception: exception);
    }
  }

  @override
  Future<ApiResult<WishlistActionResponse>> addToWishlist(
      String productId) async {
    try {
      final response = await _wishlistDataSource.addToWishlist(productId);
      return ApiResult.success(data: response);
    } on DioException catch (error) {
      final exception = ServerFailure(
        statusCode: error.response?.statusCode?.toString() ?? '0',
        message: error.response?.data['message'] ?? 'Something went wrong',
      );
      return ApiResult.failure(exception: exception);
    }
  }

  @override
  Future<ApiResult<WishlistActionResponse>> removeFromWishlist(
      String productId) async {
    try {
      final response = await _wishlistDataSource.removeFromWishlist(productId);
      return ApiResult.success(data: response);
    } on DioException catch (error) {
      final exception = ServerFailure(
        statusCode: error.response?.statusCode?.toString() ?? '0',
        message: error.response?.data['message'] ?? 'Something went wrong',
      );
      return ApiResult.failure(exception: exception);
    }
  }
}
