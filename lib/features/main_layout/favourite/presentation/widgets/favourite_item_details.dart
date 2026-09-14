import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/features/main_layout/favourite/domain/entities/wishlist_entity.dart';
import 'package:ecommerce_app/features/main_layout/favourite/presentation/widgets/custom_txt_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteItemDetails extends StatelessWidget {
  const FavouriteItemDetails({required this.product, super.key});

  final WishlistProduct product;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CustomTextWgt(
          data: product.title,
          textStyle: getSemiBoldStyle(
              color: ColorManager.primaryDark, fontSize: AppSize.s18.sp),
        ),
        Row(
          children: [
            Icon(
              Icons.star,
              color: Colors.amber,
              size: AppSize.s14.sp,
            ),
            SizedBox(width: 4.w),
            CustomTextWgt(
              data: '${product.ratingsAverage} (${product.ratingsQuantity})',
              textStyle: getMediumStyle(
                  color: ColorManager.primaryDark, fontSize: AppSize.s14.sp),
            ),
          ],
        ),
        CustomTextWgt(
          data: 'EGP ${product.price}',
          textStyle: getSemiBoldStyle(
                  color: ColorManager.primaryDark, fontSize: AppSize.s18.sp)
              .copyWith(
            letterSpacing: 0.17,
          ),
        ),
      ],
    );
  }
}
