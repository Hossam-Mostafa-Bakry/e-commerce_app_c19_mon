import 'package:ecommerce_app/features/main_layout/home/api/category_api_service.dart';
import 'package:ecommerce_app/features/main_layout/home/data/models/category_response.dart';

abstract class CategoryDataSourceInterface {
  Future<CategoryResponse> getCategories();
}

class RemoteCategoryDataSource implements CategoryDataSourceInterface {
  final CategoryApiService _categoryApiService;

  RemoteCategoryDataSource(this._categoryApiService);

  @override
  Future<CategoryResponse> getCategories() async {
    return await _categoryApiService.getCategories();
  }
}