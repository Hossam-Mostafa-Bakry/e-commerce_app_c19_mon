import 'package:json_annotation/json_annotation.dart';

part 'brand_info_response.g.dart';

@JsonSerializable(createToJson: false)
class BrandInfoResponse {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? slug;
  final String? image;

  BrandInfoResponse({this.id, this.name, this.slug, this.image});

  factory BrandInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$BrandInfoResponseFromJson(json);
}
