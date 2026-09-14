import 'package:ecommerce_app/features/main_layout/favourite/data/models/brand_info_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/category_info_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/data/models/subcategory_info_response.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/entities/wishlist_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wishlist_product_response.g.dart';

@JsonSerializable(createToJson: false)
class WishlistProductResponse {
  @JsonKey(name: '_id')
  final String? id;
  final String? title;
  final String? slug;
  final String? description;
  final num? price;
  final String? imageCover;
  final List<String>? images;
  final int? quantity;
  final int? sold;
  final num? ratingsAverage;
  final int? ratingsQuantity;
  final CategoryInfoResponse? category;
  final List<SubcategoryInfoResponse>? subcategory;
  final BrandInfoResponse? brand;

  WishlistProductResponse({
    this.id,
    this.title,
    this.slug,
    this.description,
    this.price,
    this.imageCover,
    this.images,
    this.quantity,
    this.sold,
    this.ratingsAverage,
    this.ratingsQuantity,
    this.category,
    this.subcategory,
    this.brand,
  });

  factory WishlistProductResponse.fromJson(Map<String, dynamic> json) =>
      _$WishlistProductResponseFromJson(json);

  WishlistProduct toEntity() => WishlistProduct(
        id: id ?? '',
        title: title ?? '',
        slug: slug ?? '',
        description: description ?? '',
        price: price ?? 0,
        imageCover: imageCover ?? '',
        images: images ?? [],
        quantity: quantity ?? 0,
        sold: sold ?? 0,
        ratingsAverage: ratingsAverage ?? 0,
        ratingsQuantity: ratingsQuantity ?? 0,
      );
}
