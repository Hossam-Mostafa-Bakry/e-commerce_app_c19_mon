import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/end_points.dart';
import 'package:ecommerce_app/features/main_layout/home/data/models/category_response.dart';
import 'package:retrofit/retrofit.dart';

part 'category_api_service.g.dart';

@RestApi()
abstract class CategoryApiService {
  factory CategoryApiService(Dio dio) = _CategoryApiService;

  @GET(EndPoints.categories)
  Future<CategoryResponse> getCategories();
}