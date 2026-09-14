// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_product_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistProductResponse _$WishlistProductResponseFromJson(
        Map<String, dynamic> json) =>
    WishlistProductResponse(
      id: json['_id'] as String?,
      title: json['title'] as String?,
      slug: json['slug'] as String?,
      description: json['description'] as String?,
      price: json['price'] as num?,
      imageCover: json['imageCover'] as String?,
      images:
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      quantity: (json['quantity'] as num?)?.toInt(),
      sold: (json['sold'] as num?)?.toInt(),
      ratingsAverage: json['ratingsAverage'] as num?,
      ratingsQuantity: (json['ratingsQuantity'] as num?)?.toInt(),
      category: json['category'] == null
          ? null
          : CategoryInfoResponse.fromJson(
              json['category'] as Map<String, dynamic>),
      subcategory: (json['subcategory'] as List<dynamic>?)
          ?.map((e) =>
              SubcategoryInfoResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      brand: json['brand'] == null
          ? null
          : BrandInfoResponse.fromJson(json['brand'] as Map<String, dynamic>),
    );
