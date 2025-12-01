
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:retailer/core/models/product_model.dart';
import 'package:retailer/core/services/prduct_api.dart';


class ProductsProvider extends ChangeNotifier {
  final PrductApi _apiService = PrductApi();
  final List<ProductModelentity> _products = [];

  List<ProductModelentity> get products => _products;

  get fetchProductsStream => null;

  // جلب قائمة المنتجات
  Future<List<ProductModelentity>> fetchProducts() async {
    final products = await _apiService.fetchProducts();
    return products.map((product) => ProductModelentity.fromJson(product)).toList();
  }

  // جلب منتج معين بواسطة ID
   Future<List<ProductModelentity?>> fetchProductById(int productId) async {
   List<ProductModelentity> fetchproducct = [];

    fetchproducct = await _apiService.fetchProductById(productId);
    print("5555555555555555555555555555555555555555555555555555555555555");
   print(fetchproducct);
    return fetchproducct ;
  }

  // حذف منتج
  Future<void> deleteProduct({
    required int id, // الوسيط الإلزامي
    //required String imagePath, // وسيط إضافي
  }) async {
    await _apiService.deleteProduct(id);
    notifyListeners();
  }
  // تحديث منتج
  Future<void> updateProduct(ProductModelentity data, int id) async {
    print("44444444444444444444444444444444");
    print(data.fullImageUrl);
    print(data.idCateg);
    print(data);
    await _apiService.updateProduct(data.toJson(), id);
    notifyListeners();
  }

  // إضافة منتج جديد
  Future<void> addProduct(ProductModelentity data,File img) async {
  //  // print("8888888888888888888888888888899999999999999999999999999998");
  //   print(data.idCateg);

    await _apiService.addProduct(data.toJson(),img);
    notifyListeners();
  }
}
