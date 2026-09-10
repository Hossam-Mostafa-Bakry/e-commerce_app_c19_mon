// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryResponse _$CategoryResponseFromJson(Map<String, dynamic> json) =>
    CategoryResponse(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

CategoryItemResponse _$CategoryItemResponseFromJson(
        Map<String, dynamic> json) =>
    CategoryItemResponse(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      image: json['image'] as String?,
    );
