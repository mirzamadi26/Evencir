import 'dart:convert';

import 'package:evencir_task/models/product_model.dart';
import 'package:evencir_task/utils/api_urls.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductsController extends GetxController {
  final tecSearch = TextEditingController();
  RxList<ProductModel> products = <ProductModel>[].obs;
  RxBool isLoading = false.obs;
  RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    final url = Uri.parse(ApiUrls.products);
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<ProductModel> fetchedProducts =
            (data['products'] as List)
                .map((item) => ProductModel.fromJson(item))
                .toList();
        products.assignAll(fetchedProducts);
        isLoading.value = false;
      } else {
        isLoading.value = false;

        print('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      isLoading.value = false;

      print('Error fetching products: $e');
    }
  }
}
