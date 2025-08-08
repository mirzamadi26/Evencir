import 'package:evencir_task/view/bottom_nav_bar/components/custom_navigation_bar.dart';
import 'package:evencir_task/view/bottom_nav_bar/controller/bottom_bar_controller.dart';
import 'package:evencir_task/view/categories/view/categories_view.dart';
import 'package:evencir_task/view/favorites/view/favorite_products.dart';
import 'package:evencir_task/view/products/view/products_view.dart';
import 'package:evencir_task/view/profile/view/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BottomBarController(), permanent: true);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Obx(() {
          if (controller.tabIndex.value == 0) {
            return ProductsView();
          }
          if (controller.tabIndex.value == 1) {
            return CategoriesView();
          }
          if (controller.tabIndex.value == 2) {
            return FavoriteProducts();
          }
          if (controller.tabIndex.value == 3) {
            return ProfileView();
          }
          return ProductsView();
        }),
        bottomNavigationBar: CustomNavigationBar(),
      ),
    );
  }
}
