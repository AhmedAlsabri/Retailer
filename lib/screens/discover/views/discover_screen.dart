import 'package:flutter/material.dart';
import 'package:retailer/constants.dart';
import 'package:retailer/screens/discover/views/components/expansion_category.dart';
import 'package:retailer/screens/home/views/components/categories.dart';
import 'package:retailer/screens/search/views/components/search_form.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {


 getData(){

        fetchsection().then((onValue){
          print("============> ${onValue.length}");
            setState(() {
              
            });

        });

 }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
getData();
  }
  @override
  Widget build(BuildContext context) {



   // fetchsection();
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(defaultPadding),
              child: SearchForm(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: defaultPadding, vertical: defaultPadding / 2),
              child: Text(
                "الاقسام",
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
           
         Expanded(
  child: ListView.builder(
    itemCount: wholesaleCategories.length,
    itemBuilder: (context, index) => 
      ExpansionCategory(
        svgSrc: wholesaleCategories[index].name,
        title: wholesaleCategories[index].name,
        subCategory: wholesaleCategories[index].idSection,
        cat:wholesaleCategories[index].subCategories??[],
      
      
    ),
  ),
)

          ],
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:retailer/constants.dart';
// import 'package:retailer/core/models/list_model.dart';
// import 'package:retailer/core/services/category_api.dart';
// import 'package:retailer/models/category_model.dart'; // يحتوي على CategoryModel1
// import 'package:retailer/route/route_constants.dart';
// import 'package:retailer/screens/discover/views/components/expansion_category.dart';
// import 'package:retailer/screens/search/views/components/search_form.dart';

// class DiscoverScreen extends StatefulWidget {
//   const DiscoverScreen({super.key});

//   @override
//   State<DiscoverScreen> createState() => _DiscoverScreenState();
// }

// class _DiscoverScreenState extends State<DiscoverScreen> {
//   final ApiService _apiService = ApiService();
//   List<SectionModel1> sections = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchSectionsData();
//   }

//   Future<void> fetchSectionsData() async {
//     try {
//       final response = await _apiService.fetchsections1();
//       // تحويل البيانات الواردة من API إلى قائمة من SectionModel
//       setState(() {
//         sections = response.map<SectionModel1>((json) => SectionModel1.fromJson(json)).toList();
//         isLoading = false;
//       });
//     } catch (e) {
//       print("Error fetching sections: $e");
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Padding(
//               padding: EdgeInsets.all(defaultPadding),
//               child: SearchForm(),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: defaultPadding, vertical: defaultPadding / 2),
//               child: Text(
//                 "الاقسام",
//                 style: Theme.of(context).textTheme.titleSmall,
//               ),
//             ),
//             Expanded(
//               child: isLoading
//                   ? const Center(child: CircularProgressIndicator())
//                   : ListView.builder(
//                       itemCount: sections.length,
//                       itemBuilder: (context, index) {
//                         final section = sections[index];
//                         return ExpansionCategory(
//                           section: section,
//                         );
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
