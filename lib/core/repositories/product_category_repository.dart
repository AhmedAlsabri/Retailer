import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:retailer/core/app_constant.dart';

import 'package:retailer/core/models/product_model.dart';

class ProductCategoryRepository {

  
 Future<List<ProductModelentity?>> fetchProductByCatId(int catId) async {
    
    try{

    final response = await http.get(Uri.parse('${AppConstant.baseUrl}${AppConstant.productApiGetByIdcategory}$catId'));
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData.containsKey('data') && jsonData['data'] is List) {
        return List<Map<String, dynamic>>.from(jsonData['data']).map((product) => ProductModelentity.fromJson(product)).toList();
      } else {
        return [];
      }
    } else {
       return [];
      //throw Exception('Failed to load products');
    }
  } catch (e) {
     return [];
    //print("Error in fetching products: $e");
    //rethrow; // لإعادة طرح الاستثناء
  }
}
}
