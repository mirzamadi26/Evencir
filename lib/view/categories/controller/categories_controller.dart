import 'dart:convert';

import 'package:evencir_task/models/category_model.dart';
import 'package:evencir_task/models/product_model.dart';
import 'package:evencir_task/utils/api_urls.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CategoriesController extends GetxController {
  final tecSearch = TextEditingController();
  final tecSearchProducts = TextEditingController();

  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxList<ProductModel> categoryProducts = <ProductModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingProducts = false.obs;
  String selectedCategoryName = '';
  RxString searchQuery = ''.obs;
  RxString searchProductsQuery = ''.obs;

  @override
  void onInit() {
    fetchCategories();

    super.onInit();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse(ApiUrls.poductCategories),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        categories.value = data.map((e) => CategoryModel.fromJson(e)).toList();
        print(categories);
      } else {
        Get.snackbar('Error', 'Failed to load categories');
      }
    } catch (e) {
      Get.snackbar('Error', 'Exception: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCategoryProducts(String categoryUrl) async {
    try {
      isLoadingProducts.value = true;
      final response = await http.get(Uri.parse(categoryUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        categoryProducts.value =
            (data['products'] as List)
                .map((e) => ProductModel.fromJson(e))
                .toList();
        isLoadingProducts.value = false;
        print(categoryProducts);
      } else {
        isLoadingProducts.value = false;
        Get.snackbar('Error', 'Failed to fetch products for category');
      }
    } catch (e) {
      isLoadingProducts.value = false;

      Get.snackbar('Error', 'Error: $e');
    } finally {}
  }
}
