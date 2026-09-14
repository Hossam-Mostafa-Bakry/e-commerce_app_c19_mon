import 'package:json_annotation/json_annotation.dart';

part 'subcategory_info_response.g.dart';

@JsonSerializable(createToJson: false)
class SubcategoryInfoResponse {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? slug;
  final String? category;

  SubcategoryInfoResponse({this.id, this.name, this.slug, this.category});

  factory SubcategoryInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$SubcategoryInfoResponseFromJson(json);
}
