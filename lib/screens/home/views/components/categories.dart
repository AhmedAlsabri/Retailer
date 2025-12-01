import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:retailer/core/models/section_Model.dart';
import 'package:retailer/core/models/category_model.dart';



import 'package:retailer/core/services/category_api.dart';
import 'package:retailer/screens/bookmark/views/bookmark_screen.dart';

import '../../../../constants.dart';

// نموذج القسم
class CategoryModel {
  final String name;
  final String? svgSrc;
  final String route;

  CategoryModel({
    required this.name,
    this.svgSrc,
    required this.route,
  });
}

 final ApiService _apiService = ApiService();
  List<SectionModel> _products = [];
    List<CategoryModel1>  cat=[];
    List<CategoryModel1>  catALL=[];

  List<SectionModel> get products => _products;
Future<List<SectionModel>> fetchsection() async {
  try {
    final products = await _apiService.fetchsections();
    print("after function");
    print('==============================================');
    wholesaleCategories= products.map((product) => SectionModel.fromJson(product)).toList();

    return wholesaleCategories;
  } catch (e) {
    print("Error: $e");
    return [];
    
  }
}

  List<CategoryModel1> _subCategories = [];

  List<CategoryModel1> get subCategories => _subCategories;


Future<void> fetchcategory(int secid) async {
  try {
    final Categories = await _apiService.fetchcategoryById(secid);
    print("after function");
    print('==============================================');
    wholesaleCategories1= Categories.map((product) => CategoryModel1.fromJson(product)).toList();
  } catch (e) {
    print("Error: $e");
   
  }
}
Future<void> fetchcategoryALL() async {
  try {
    final Categories = await _apiService.fetchcategoryALL();
    print("after function");
    catALL= Categories.map((product) => CategoryModel1.fromJson(product)).toList();
    print(catALL[0].name);
  } catch (e) {
    print("Error: $e");
   
  }
}

List<CategoryModel1> wholesaleCategories1 =_subCategories;

// قائمة الأقسام
List<SectionModel> wholesaleCategories =_products;

// final List<CategoryModel> wholesaleCategories2 = [
//   CategoryModel(
//     title: wholesaleCategories.,
//     svgSrc: "assets/icons/Sale.svg",
//     subCategories: [
//       CategoryModel(title: "جميع المكملات"),
//       CategoryModel(title: "معلبات"),
//       CategoryModel(title: "زيوت وسكر"),
//       CategoryModel(title: "مشروبات"),
//       CategoryModel(title: "دقيق ورز"),
//     ],
//   ),

 
// ];
//  [
  // CategoryModel(name: "جميع الأقسام", route: bookmarkScreenRoute,products ;
  // CategoryModel(
  //   name: "المواد الغذائية",
  //   svgSrc: "assets/icons/Sale.svg",
  //   route: bookmarkScreenRoute,
  // ),
  // CategoryModel(
  //   name: "ملبوسات",
  //   svgSrc: "assets/icons/Man.svg",
  //   route: bookmarkScreenRoute,
  // ),
  // CategoryModel(
  //   name: "مواد غذائية",
  //   svgSrc: "assets/icons/Woman.svg",
  //   route: bookmarkScreenRoute,
  // ),
  // CategoryModel(
  //   name: "القرطاسية",
  //   svgSrc: "assets/icons/Child.svg",
  //   route: bookmarkScreenRoute,
  // ),
// ];

// واجهة الأقسام
class Categories extends StatelessWidget {
  const Categories({super.key});
   final String? name= "جميع الأقسام";

  @override
  Widget build(BuildContext context) {
    fetchcategoryALL();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          catALL.length,
          (index) => Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? defaultPadding : defaultPadding / 2,
              right:
                  index == catALL.length - 1 ? defaultPadding : 0,
            ),
            child: CategoryBtn(
              category: catALL[index].name,
              svgSrc: catALL[index].fullImageUrl,
              isActive: index == 0,
              press: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
         BookmarkScreen(categoryId: catALL[index].idcategories,categoryName: catALL[index].name,),));

               
              },
            ),
          ),
        ),
      ),
    );
  }
}

// زر القسم
class CategoryBtn extends StatelessWidget {
  const CategoryBtn({
    super.key,
    required this.category,
    this.svgSrc,
    required this.isActive,
    required this.press,
  });

  final String category;
  final String? svgSrc;
  final bool isActive;
  final VoidCallback press;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      borderRadius: const BorderRadius.all(Radius.circular(30)),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
        decoration: BoxDecoration(
          color: isActive ? primaryColor : Colors.transparent,
          border: Border.all(
            color:
                isActive ? Colors.transparent : Theme.of(context).dividerColor,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(30)),
        ),
        child: Row(
          children: [
            if (svgSrc != null)
              SvgPicture.asset(
                svgSrc!,
                height: 20,
                colorFilter: ColorFilter.mode(
                  isActive ? Colors.white : Theme.of(context).iconTheme.color!,
                  BlendMode.srcIn,
                ),
              ),
            if (svgSrc != null) const SizedBox(width: defaultPadding / 2),
            Text(
              category,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? Colors.white
                    : Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
