  import 'package:retailer/core/models/section_Model.dart';
import 'package:retailer/core/services/category_api.dart';

class CategoryModel {

  final String title;
  final String? image, svgSrc;
  final List<CategoryModel>? subCategories;

  CategoryModel({
    required this.title,
    this.image,
    this.svgSrc,
    this.subCategories,
  });
}

    final ApiService _apiService = ApiService();
  List<SectionModel> _products = [];

  List<SectionModel> get products => _products;
Future<List<SectionModel>> fetchsection() async {
  try {
    final products = await _apiService.fetchsections();
    print("after function");
    return products.map((product) => SectionModel.fromJson(product)).toList();
  } catch (e) {
    print("Error: $e");
    return [];
  }
}
final List<CategoryModel> wholesaleCategoriesWithImage = [
  CategoryModel(title: "مواد غذائية", image: "https://i.imgur.com/5M89G2P.png"),
  CategoryModel(title: "ملبوسات", image: "https://i.imgur.com/UM3GdWg.png"),
  CategoryModel(title: "قرطاسية", image: "https://i.imgur.com/Lp0D6k5.png"),
  CategoryModel(title: "ملبوسات", image: "https://i.imgur.com/3mSE5sN.png"),
];

final List<SectionModel> wholesaleCategories = products;
//   CategoryModel(
//     title: "المواد الغذائية",
//     svgSrc: "assets/icons/Sale.svg",
//     subCategories: [
//       CategoryModel(title: "جميع المكملات"),
//       CategoryModel(title: "معلبات"),
//       CategoryModel(title: "زيوت وسكر"),
//       CategoryModel(title: "مشروبات"),
//       CategoryModel(title: "دقيق ورز"),
//     ],
//   ),
//   CategoryModel(
//     title: "ملبوسات",
//     svgSrc: "assets/icons/Man&Woman.svg",
//     subCategories: [
//       CategoryModel(title: "جميع الملبوسات"),
//       CategoryModel(title: "احذية"),
//       CategoryModel(title: "ملابس وجواكت"),
//     ],
//   ),
//   CategoryModel(
//     title: "القرطاسية",
//     svgSrc: "assets/icons/Child.svg",
//     subCategories: [
//       CategoryModel(title: "جميع القرطاسيات والادوات المكتبية"),
//       CategoryModel(title: "قرطاسية"),
//       CategoryModel(title: "ادوات مكتبية"),
//     ],
//   ),
//   CategoryModel(
//     title: "اكسسوارات",
//     svgSrc: "assets/icons/Accessories.svg",
//     subCategories: [
//       CategoryModel(title: "جميع الاكسسوارات"),
//       CategoryModel(title: "اكسسوارات جديدة"),
//     ],
//   ),
// ];
