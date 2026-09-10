import 'package:ecommerce_app/core/network/api_result.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_data.dart';
import 'package:ecommerce_app/features/main_layout/home/domain/repositories/category_repo.dart';

class GetCategoriesUseCase {

  final CategoryRepo _categoryRepo;

  GetCategoriesUseCase(this._categoryRepo);

  Future<ApiResult<List<CategoryData>>> execute() async {
    return await _categoryRepo.getCategoriesList();
  }
}


/// feature [API]
///
/// 1- entity
/// 2- repository
/// 3- use_case