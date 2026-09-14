import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:flutter/material.dart';

class HeartButton extends StatelessWidget {
  final void Function()? onTap;
  final bool isWishlisted;

  const HeartButton({
    super.key,
    required this.onTap,
    this.isWishlisted = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      onTap: onTap,
      child: Material(
        color: ColorManager.white,
        elevation: 5,
        shape: const StadiumBorder(),
        shadowColor: ColorManager.black,
        child: Padding(
            padding: const EdgeInsets.all(6),
            child: ImageIcon(
              AssetImage(
                isWishlisted ? IconsAssets.icClickedHeart : IconsAssets.icHeart,
              ),
              color: ColorManager.primary,
            )),
      ),
    );
  }
}
