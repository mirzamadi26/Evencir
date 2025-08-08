import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_images.dart';
import 'package:evencir_task/utils/app_routes.dart';
import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:evencir_task/view/categories/controller/categories_controller.dart';
import 'package:evencir_task/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoriesController());
    return Obx(
      () => ModalProgressHUD(
        progressIndicator: Center(
          child: LoadingAnimationWidget.inkDrop(
            color: AppColors.primaryColor,
            size: 30,
          ),
        ),
        inAsyncCall: controller.isLoadingProducts.value,
        child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.ph,
                Center(
                  child: Text(
                    "Categories",
                    style: AppTextStyles.getPlayfair(24.sp, 6.weight),
                  ),
                ),
                20.ph,
                CustomSearchField(
                  prefix: Icon(Icons.search).paddingOnly(left: 10, right: 5),
                  prefixConstraints: BoxConstraints(),
                  controller: controller.tecSearch,
                  hintText: 'Search here...',
                  onChanged: (value) => controller.searchQuery.value = value,
                ),
                10.ph,
                Obx(() {
                  final query = controller.searchQuery.value.toLowerCase();

                  final filteredCategories =
                      controller.categories.where((category) {
                        return category.name.toLowerCase().contains(query);
                      }).toList();
                  return Text(
                    "${filteredCategories.length} results found",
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

                    final filteredCategories =
                        controller.categories.where((category) {
                          return category.name.toLowerCase().contains(query);
                        }).toList();
                    return GridView.builder(
                      padding: const EdgeInsets.all(0),
                      shrinkWrap: true,

                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 30,
                        mainAxisSpacing: 20,
                        childAspectRatio: 1.15,
                      ),
                      itemCount: filteredCategories.length, // Your item list
                      itemBuilder: (context, index) {
                        final category = filteredCategories[index];
                        return InkWell(
                          onTap: () async {
                            await controller.fetchCategoryProducts(
                              category.url,
                            );
                            controller.selectedCategoryName = category.name;
                            Get.toNamed(AppRoutes.categoryProducts);
                          },
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    AppImages.categoryImage,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),

                              Positioned(
                                bottom: 25.h,
                                left: 15.w,
                                child: Text(
                                  category.name,
                                  style: AppTextStyles.getPoppins(
                                    12.sp,
                                    6.weight,
                                    AppColors.whiteColor,
                                  ),
                                ),
                              ),
                            ],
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
      ),
    );
  }
}
