import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:retailer/core/models/category_model.dart';
import '../../../../constants.dart';
import '../../../bookmark/views/bookmark_screen.dart';

class ExpansionCategory extends StatelessWidget {
   ExpansionCategory({
    super.key,
    required this.title,
   required this.subCategory,
    required this.svgSrc,
    required this.cat
  });

  final String title, svgSrc;
  final int subCategory;
    List<CategoryModel1>  cat=[];
// void  fetchcatbysecid() async{

//      fetchcategory(subCategory);

// }
   @override
  Widget build(BuildContext context) {


    return ExpansionTile(
      iconColor: Theme.of(context).textTheme.bodyLarge!.color,
      collapsedIconColor: Theme.of(context).textTheme.bodyMedium!.color,
      leading: SvgPicture.asset(
        svgSrc,
        height: 24,
        width: 24,
        colorFilter: ColorFilter.mode(
          Theme.of(context).iconTheme.color!,
          BlendMode.srcIn,
        ),
      ),
      title: Text(
        title,  
        style: const TextStyle(fontSize: 14),
      ),
      textColor: Theme.of(context).textTheme.bodyLarge!.color,
      childrenPadding: const EdgeInsets.only(left: defaultPadding * 3.5),
      children: List.generate(
        cat.length,
        (index) => Column(
          children: [
            ListTile(
              onTap: () {
                     print("CateId ====> ${cat[index].idcategories}");
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                       BookmarkScreen(categoryId: cat[index].idcategories,categoryName: cat[index].name,),));
                // Navigator.pushNamed(
                //   context,
                //   bookmarkScreenRoute,
                //   arguments: cat[index].idcategories, // إرسال اسم الفئة
                // );
              },
              title: Text(
                cat[index].name,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            if (index < cat.length - 1) const Divider(height: 1),
          ],
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:retailer/core/models/list_model.dart';
// import 'package:retailer/models/category_model.dart';
// import 'package:retailer/route/route_constants.dart';
// import '../../../../constants.dart';

// class ExpansionCategory extends StatelessWidget {
//   final SectionModel1 section;

//   const ExpansionCategory({super.key, required this.section});

//   @override
//   Widget build(BuildContext context) {
//     return ExpansionTile(
//       iconColor: Theme.of(context).textTheme.bodyLarge!.color,
//       collapsedIconColor: Theme.of(context).textTheme.bodyMedium!.color,
//       leading: SvgPicture.asset(
//         section.svgSrc,
//         height: 24,
//         width: 24,
//         colorFilter: ColorFilter.mode(
//           Theme.of(context).iconTheme.color ?? Colors.black,
//           BlendMode.srcIn,
//         ),
//       ),
//       title: Text(
//         section.name,
//         style: const TextStyle(fontSize: 14),
//       ),
//       textColor: Theme.of(context).textTheme.bodyLarge!.color,
//       childrenPadding: const EdgeInsets.only(left: defaultPadding * 3.5),
//       children: section.categories.map((category) {
//         return Column(
//           children: [
//             ListTile(
//               onTap: () {
//                 Navigator.pushNamed(
//                   context,
//                   bookmarkScreenRoute,
//                   arguments: category.idcategories,
//                 );
//               },
//               title: Text(
//                 category.name,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               leading: Image.network(
//                 category.fullImageUrl,
//                 width: 30,
//                 height: 30,
//               ),
//             ),
//             const Divider(height: 1),
//           ],
//         );
//       }).toList(),
//     );
//   }
// }
