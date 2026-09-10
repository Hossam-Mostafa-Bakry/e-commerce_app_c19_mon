import 'package:ecommerce_app/features/main_layout/home/domain/entities/category_data.dart';

class CategoryModel extends CategoryData {

  const CategoryModel({
    required super.id,
    required super.name,
    required super.image,
  });


  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json["_id"],
    name: json["name"],
    image: json["image"],
  );
}


/// Retrofit [DIO]