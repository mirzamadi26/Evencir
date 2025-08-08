import 'package:evencir_task/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  final tecSearch = TextEditingController();

  var favoriteProducts = <ProductModel>[].obs;
  RxString searchQuery = ''.obs;

  void toggleFavorite(ProductModel product) {
    if (favoriteProducts.contains(product)) {
      favoriteProducts.remove(product);
    } else {
      favoriteProducts.add(product);
    }
  }

  bool isFavorite(ProductModel product) {
    return favoriteProducts.contains(product);
  }
}
