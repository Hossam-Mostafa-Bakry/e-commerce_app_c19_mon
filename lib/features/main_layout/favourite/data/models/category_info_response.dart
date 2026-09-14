import 'package:json_annotation/json_annotation.dart';

part 'category_info_response.g.dart';

@JsonSerializable(createToJson: false)
class CategoryInfoResponse {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? slug;
  final String? image;

  CategoryInfoResponse({this.id, this.name, this.slug, this.image});

  factory CategoryInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryInfoResponseFromJson(json);
}
