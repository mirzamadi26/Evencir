import 'package:cached_network_image/cached_network_image.dart';
import 'package:evencir_task/models/product_model.dart';
import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_images.dart';
import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProductWidget extends StatelessWidget {
  const ProductWidget({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      width: Get.width,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(5),
          bottomRight: Radius.circular(5),
        ),
        border: Border(
          bottom: BorderSide(
            color: AppColors.primaryColor.withValues(alpha: 0.1),
          ),
          left: BorderSide(
            color: AppColors.primaryColor.withValues(alpha: 0.1),
          ),
          right: BorderSide(
            color: AppColors.primaryColor.withValues(alpha: 0.1),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CachedNetworkImage(
              imageUrl: product.thumbnail,
              height: 177.h,
              fit: BoxFit.cover,
              placeholder:
                  (context, url) => Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          ),
          15.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  product.title,
                  style: AppTextStyles.getPoppins(14.sp, 6.weight),
                ),
              ),
              Text(
                "\$${product.price}",
                style: AppTextStyles.getPoppins(16.sp, 6.weight),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                product.rating.toString(),
                style: AppTextStyles.getPoppins(10.sp, 6.weight),
              ),
              5.pw,
              RatingBar.builder(
                initialRating: product.rating,
                minRating: 1,
                ignoreGestures: true,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 11.h,

                itemBuilder:
                    (context, _) => Icon(Icons.star, color: Colors.amber),
                onRatingUpdate: (rating) {},
              ),
            ],
          ),
          5.ph,
          Text(
            product.brand,
            style: AppTextStyles.getPoppins(
              10.sp,
              4.weight,
              AppColors.primaryColor.withValues(alpha: 0.5),
            ),
          ),
          10.ph,
          Text(
            product.category,
            style: AppTextStyles.getPoppins(
              10.sp,
              4.weight,
              AppColors.primaryColor,
            ),
          ),
          17.ph,
        ],
      ),
    );
  }
}
