import 'package:evencir_task/view/bottom_nav_bar/view/bottom_nav_bar.dart';
import 'package:evencir_task/view/categories/view/category_products.dart';
import 'package:evencir_task/view/products/view/product_details.dart';
import 'package:evencir_task/view/splash/view/splash_view.dart';
import 'package:get/get.dart';

class AppRoutes {
  static String splashView = "/splashView";
  static String bottomNavBar = "/bottomNavBar";
  static String categoryProducts = "/categoryProducts";
  static String productDetails = "/productDetails";

  static List<GetPage> routes = [
    GetPage(
      name: splashView,
      page: () => SplashView(),
      transition: Transition.fade,
    ),

    GetPage(
      name: bottomNavBar,
      page: () => BottomNavBar(),
      transition: Transition.fade,
    ),
    GetPage(
      name: categoryProducts,
      page: () => CategoryProducts(),
      transition: Transition.fade,
    ),
    GetPage(
      name: productDetails,
      page: () => ProductDetails(),
      transition: Transition.fade,
    ),
  ];
}
