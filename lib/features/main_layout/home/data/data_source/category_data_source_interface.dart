import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/api_interface.dart';
import 'package:ecommerce_app/core/network/end_points.dart';

abstract class CategoryDataSourceInterface {
  Future<Response> getCategories();
}

class RemoteCategoryDataSource implements CategoryDataSourceInterface {
  final ApiInterface _apiInterface;

  RemoteCategoryDataSource(this._apiInterface);

  @override
  Future<Response> getCategories() async {
    return await _apiInterface.get(
      EndPoints.categories,
    );
  }
}
