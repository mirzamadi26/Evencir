import 'package:evencir_task/view/bottom_nav_bar/controller/bottom_bar_controller.dart';
import 'package:evencir_task/view/categories/controller/categories_controller.dart';
import 'package:evencir_task/view/favorites/controller/favorite_controller.dart';
import 'package:evencir_task/view/products/controller/products_controller.dart';
import 'package:evencir_task/view/splash/controller/splash_controller.dart';
import 'package:get/get.dart';

class ScreenBindings extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SplashController());
    Get.lazyPut(() => BottomBarController());
    Get.lazyPut(() => ProductsController());
    Get.lazyPut(() => CategoriesController());
    Get.put(FavoriteController());
  }
}
