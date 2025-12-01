class SectionModel1 {
  final int idSection;
  final String name;
  final String svgSrc;
  final List<CategoryModel1> categories;

  SectionModel1({
    required this.idSection,
    required this.name,
    required this.svgSrc,
    required this.categories,
  });

  // دالة تحويل من JSON
  factory SectionModel1.fromJson(Map<String, dynamic> json) => SectionModel1(
    idSection: json['idSection'],
    name: json['name'],
    svgSrc: json['svgSrc'],
    // تأكد من أن بيانات الأصناف موجودة كقائمة في JSON
    categories: (json['categories'] as List<dynamic>)
        .map((cat) => CategoryModel1.fromJson(cat))
        .toList(),
  );
}

class CategoryModel1 {
  final int idcategories;
  final String name;
  final String catImage;
  final int idsections;

  CategoryModel1({
    required this.idcategories,
    required this.name,
    required this.catImage,
    required this.idsections,
  });

  String get fullImageUrl {
    final String baseUrl = 'http://localhost:5243/'; // استبدل برابط الخادم الصحيح
    if (catImage.startsWith('images\\')) {
      String formattedPath = catImage.replaceAll('\\', '/');
      return '$baseUrl$formattedPath';
    }
    return catImage;
  }

  factory CategoryModel1.fromJson(Map<String, dynamic> json) => CategoryModel1(
    idcategories: json['idcategories'],
    name: json['name'],
    catImage: json['catImage'],
    idsections: json['idsections'],
  );
}
