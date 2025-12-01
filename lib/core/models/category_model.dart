
class CategoryModel1 {
  final int idcategories;
  String name;
  final String catImage;
  final int idsections;

  CategoryModel1({
    required this.idcategories,
    required this.name,
    required this.catImage,
    required this.idsections,
  });

  // إضافة دالة لتحويل المسار المحلي إلى URL صالح
  String get fullImageUrl {
    final String baseUrl = 'http://localhost:5243/'; // استبدل بهذا الرابط الصحيح للخادم
    if (catImage.startsWith('images\\')) {
      // استبدال \ بـ /
      String formattedPath = catImage.replaceAll('\\', '/');
      return '$baseUrl$formattedPath';
    }
    return catImage; // إذا كان المسار بالفعل يحتوي على URL كامل
  }

  factory CategoryModel1.fromJson(Map<String, dynamic> json) => CategoryModel1(
    idcategories: json['idcategories'],
    name: json['name'],
    catImage: json['catImage'],
    idsections: json['idsections'],
  );

  Map<String, dynamic> toJson() => {
    'idcategories': idcategories,
    'name': name,
    'catImage': catImage,
    'idsections': idsections,
  };
}



  // List<CategoryModel1> getCategories() {
  //   return [
  //     CategoryModel1(
  //       idcategories: 1,idsections: 1,
  //         name: 'هواتف', catImage: 'assets/images/categories/phone.png'),
  //               CategoryModel1(
  //       idcategories: 1,idsections: 1,
  //         name: 'هواتف8', catImage: 'assets/images/categories/phone.png')
  //   ];
  // }

