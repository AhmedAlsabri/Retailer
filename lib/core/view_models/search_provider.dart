import 'package:flutter/cupertino.dart';
import 'package:retailer/core/models/product_model.dart';
import 'package:retailer/core/services/prduct_api.dart';


class SearchProvider with ChangeNotifier {
  SearchProvider() {
    fetchProducts();
  }
  final PrductApi _apiService = PrductApi();

   List<ProductModelentity> _products = [];

  List<ProductModelentity> get products => _products;
//  Future<List<ProductModelentity>> fetchProducts() async {
//     final products = await _apiService.fetchProducts();
//     return products.map((product) => ProductModelentity.fromJson(product)).toList();
//   }

  // تحميل المنتجات (يمكن تعديلها حسب المصدر الحقيقي للبيانات)
  Future<void> fetchProducts() async {
    try {
      // محاكاة تحميل البيانات
      await Future.delayed(const Duration(seconds: 2));
     final products = await _apiService.fetchProducts();
    _products= products.map((product) => ProductModelentity.fromJson(product)).toList();
      // _products.addAll([
      //   ProductModelentity(
      //     idPro: 1,
      //     name: 'منتج 1',
      //     prodImage: 'images\\product1.jpg',
      //     descrption: 'وصف المنتج 1',
      //     unite: 'قطعة',
      //     idCateg: 1,
      //     idWho: 1,
      //   ),
      //   ProductModelentity(
      //     idPro: 2,
      //     name: 'منتج 2',
      //     prodImage: 'images\\product2.jpg',
      //     descrption: 'وصف المنتج 2',
      //     unite: 'علبة',
      //     idCateg: 2,
      //     idWho: 2,
      //   ),
      // ]);
      notifyListeners();
    } catch (e) {
      print('Error loading products: $e');
    }
  }

  // دالة البحث باستخدام الحقول الموجودة في ProductModelentity
  List<ProductModelentity> searchQuery(String query) {
    return _products.where((element) =>
        element.name.toLowerCase().contains(query.toLowerCase()) ||
        element.descrption.toLowerCase().contains(query.toLowerCase()) ||
        element.unite.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}

  Future<void> fetchProducts() async {
    // هنا يمكنك إضافة منطق لجلب المنتجات من API محلي أو قاعدة بيانات SQLite
    // مثال:
    // final products = await ApiService().fetchProducts();
    // _products.addAll(products);
    // notifyListeners();

    // بديل مؤقت: استخدام قائمة فارغة
   
  
}