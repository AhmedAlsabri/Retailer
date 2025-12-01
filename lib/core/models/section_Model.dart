
import 'package:retailer/core/models/category_model.dart';

class SectionModel {
  final int idSection;
  String name;
  String sectionImg;
 List<CategoryModel1>? subCategories;


  SectionModel({
    required this.idSection,
    required this.name,
   required this.sectionImg,
    this.subCategories,
  });

  // إضافة دالة لتحويل المسار المحلي إلى URL صالح
    // ✅ تحويل المسار المحلي إلى URL صالح
  String get fullImageUrl {
    final String baseUrl = 'http://localhost:5243/'; // استبدل بهذا الرابط الصحيح للخادم
    if (sectionImg.startsWith('images\\')) {
      // استبدال \ بـ /
      String formattedPath = sectionImg.replaceAll('\\', '/');
      return '$baseUrl$formattedPath';
    }
    return sectionImg; // إذا كان المسار بالفعل يحتوي على URL كامل
  }

  factory SectionModel.fromJson(Map<String, dynamic> json) => SectionModel(
    idSection: json['idSection']??0,
    name: json['name']??"",
    sectionImg: json['sectionImg']??"",
 subCategories:  json['categories'] == null?[]:(json['categories'] as List)
          .map((item) => CategoryModel1.fromJson(item))
          .toList(),
   
  );

  // Map<String, dynamic> toJson() => {
  //   'idSection': idSection,
  //   'name': name,
  //   'sectionImg': sectionImg,
  //    'subCategories': CategoryModel1.map((item) => item.toJson()).toList(),

  // };
}

