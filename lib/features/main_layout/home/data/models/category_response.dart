import 'package:json_annotation/json_annotation.dart';
import 'package:ecommerce_app/features/main_layout/home/data/models/category_model.dart';

part 'category_response.g.dart';

@JsonSerializable(createToJson: false)
class CategoryResponse {
  final List<CategoryItemResponse>? data;

  CategoryResponse({this.data});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);
}

@JsonSerializable(createToJson: false)
class CategoryItemResponse {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? image;

  CategoryItemResponse({this.id, this.name, this.image});

  factory CategoryItemResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryItemResponseFromJson(json);

  CategoryModel toEntity() => CategoryModel(
        id: id ?? '',
        name: name ?? '',
        image: image ?? '',
      );
}