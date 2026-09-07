import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_data.dart';

abstract class CategoryRepo {
  Future<ApiResult<List<CategoryData>>> getCategoriesList();
}
