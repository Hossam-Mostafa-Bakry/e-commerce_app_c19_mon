import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/failures/server_failure.dart';
import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/home/data/data_source/category_data_source_interface.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_data.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/repositories/category_repo.dart';

class CategoryRepoImp implements CategoryRepo {
  final CategoryDataSourceInterface _categoryDataSourceInterface;

  CategoryRepoImp(this._categoryDataSourceInterface);

  @override
  Future<ApiResult<List<CategoryData>>> getCategoriesList() async {
    try {
      final response = await _categoryDataSourceInterface.getCategories();

      final categories =
          response.data?.map((item) => item.toEntity()).toList() ?? [];

      return ApiResult.success(data: categories);
    } on DioException catch (error) {
      final exception = ServerFailure(
        statusCode: error.response!.statusCode.toString(),
        message: error.response!.data['message'],
      );

      return ApiResult.failure(exception: exception);
    }
  }
}