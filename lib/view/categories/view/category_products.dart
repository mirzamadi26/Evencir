import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_routes.dart';

import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:evencir_task/view/categories/controller/categories_controller.dart';
import 'package:evencir_task/view/products/components/product_widget.dart';
import 'package:evencir_task/view/products/controller/products_controller.dart';
import 'package:evencir_task/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CategoryProducts extends StatelessWidget {
  const CategoryProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CategoriesController>();
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              20.ph,
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Spacer(),
                  Text(
                    controller.selectedCategoryName,
                    style: AppTextStyles.getPlayfair(24.sp, 6.weight),
                  ),
                  Spacer(),
                ],
              ),
              20.ph,
              CustomSearchField(
                prefix: Icon(Icons.search).paddingOnly(left: 10, right: 5),
                prefixConstraints: BoxConstraints(),
                controller: controller.tecSearchProducts,
                hintText: 'Search here...',
                onChanged:
                    (value) => controller.searchProductsQuery.value = value,
              ),
              10.ph,
              Obx(() {
                final query =
                    controller.searchProductsQuery.value.toLowerCase();

                final filteredProducts =
                    controller.categoryProducts.where((product) {
                      return product.title.toLowerCase().contains(query);
                    }).toList();
                return Text(
                  "${filteredProducts.length} results found",
                  style: AppTextStyles.getPoppins(
                    10.sp,
                    4.weight,
                    AppColors.primaryColor.withValues(alpha: 0.25),
                  ),
                );
              }),
              20.ph,
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: AppColors.primaryColor,
                        size: 30,
                      ),
                    );
                  }
                  final query =
                      controller.searchProductsQuery.value.toLowerCase();

                  final filteredProducts =
                      controller.categoryProducts.where((product) {
                        return product.title.toLowerCase().contains(query);
                      }).toList();
                  return ListView.builder(
                    itemCount: filteredProducts.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: InkWell(
                          onTap: () {
                            Get.toNamed(
                              AppRoutes.productDetails,
                              arguments: product,
                            );
                          },
                          child: ProductWidget(product: product),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
