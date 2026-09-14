import 'package:equatable/equatable.dart';

class WishlistProduct extends Equatable {
  final String id;
  final String title;
  final String slug;
  final String description;
  final num price;
  final String imageCover;
  final List<String> images;
  final int quantity;
  final int sold;
  final num ratingsAverage;
  final int ratingsQuantity;

  const WishlistProduct({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.price,
    required this.imageCover,
    required this.images,
    required this.quantity,
    required this.sold,
    required this.ratingsAverage,
    required this.ratingsQuantity,
  });

  @override
  List<Object?> get props => [id];
}
