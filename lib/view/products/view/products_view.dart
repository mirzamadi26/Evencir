import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_routes.dart';

import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:evencir_task/view/products/components/product_widget.dart';
import 'package:evencir_task/view/products/controller/products_controller.dart';
import 'package:evencir_task/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductsController());
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.ph,
            Center(
              child: Text(
                "Products",
                style: AppTextStyles.getPlayfair(24.sp, 6.weight),
              ),
            ),
            20.ph,
            CustomSearchField(
              prefix: Icon(Icons.search).paddingOnly(left: 10, right: 5),
              prefixConstraints: BoxConstraints(),
              controller: controller.tecSearch,
              onChanged: (value) => controller.searchQuery.value = value,
              hintText: 'Search here...',
            ),
            10.ph,
            Obx(() {
              final query = controller.searchQuery.value.toLowerCase();

              final filteredProducts =
                  controller.products.where((product) {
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
                final query = controller.searchQuery.value.toLowerCase();

                final filteredProducts =
                    controller.products.where((product) {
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
    );
  }
}
