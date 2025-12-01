import 'package:retailer/core/app_constant.dart';

class ProductModelentity {
   int idPro;
  String name;
  String prodImage;
  String descrption;
  String unite;
  int idCateg;
   int idWho;


  ProductModelentity({
    required this.idPro,
    required this.name,
    required this.prodImage,
    required this.descrption,
    required this.unite,
    required this.idCateg,
    required this.idWho,

  });

  // ✅ تحويل المسار المحلي إلى URL صالح
  String get fullImageUrl {
   
    if (prodImage.startsWith('images\\')) {
      // استبدال \ بـ /
      String formattedPath = prodImage.replaceAll('\\', '/');
      return '${AppConstant.baseUrlImage}$formattedPath';
    }
    return prodImage; // إذا كان المسار بالفعل يحتوي على URL كامل
  }

  // ✅ تحويل JSON إلى كائن ProductModel
  factory ProductModelentity.fromJson(Map<String, dynamic> json) => ProductModelentity(
        idPro: json['idPro']??0,
        name: json['name']??"",
        prodImage: json['prodImage']??"",
        descrption: json['descrption']??"",
        unite: json['unite']??"",
        idCateg: json['idCateg']??0,
        idWho: json['idWho']??0,
      
      );

  // ✅ تحويل كائن ProductModel إلى JSON
  Map<String, dynamic> toJson() => {
        'idPro': idPro,
        'name': name,
        'prodImage': prodImage,
        'descrption': descrption,
        'unite': unite,
        'idCateg': idCateg,
        'idWho': idWho,
        
      };
}

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:json_annotation/json_annotation.dart';

// part 'product_model.g.dart';

// @JsonSerializable()
// class ProductModel with ChangeNotifier {
//   String id;
//   String name;
//   double price;
//   String brand;
//   String description;
//   List<String>? imageUrls;
//   String category;
//   int quantity;
//   bool isPopular;

//   ProductModel({
//     this.id = '',
//     this.name = '',
//     this.price = 0,
//     this.brand = '',
//     this.description = '',
//     this.imageUrls,
//     this.category = '',
//     this.quantity = 0,
//     this.isPopular = false,
//   });

//   factory ProductModel.fromJson(Map<String, dynamic> json) =>
//       _$ProductModelFromJson(json);

//   Map<String, dynamic> toJson() => _$ProductModelToJson(this);

//   // Additional fields for OrderModel compatibility
//   String get productId => id;
//   String get productName => name;
// }
