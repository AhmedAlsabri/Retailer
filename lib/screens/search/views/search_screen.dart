import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class Full extends StatefulWidget {
  const Full({super.key});

  @override
  _FullState createState() => _FullState();
}

class _FullState extends State<Full> {
  String query = '';
  List<String> searchHistory = ['Laptops', 'Shoes', 'Smartphones'];
  List<String> results = [];
  List<String> suggestions = ['Laptop', 'Smartwatch', 'Tablet', 'Camera'];
  late stt.SpeechToText speech;

  @override
  void initState() {
    super.initState();
    speech = stt.SpeechToText();
  }

  void performSearch(String query) {
    setState(() {
      results = suggestions
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
      if (!searchHistory.contains(query)) {
        searchHistory.add(query);
      }
    });
  }

  void clearSearch() {
    setState(() {
      query = '';
      results.clear();
    });
  }

  void startVoiceSearch() async {
    bool available = await speech.initialize();
    if (available) {
      speech.listen(onResult: (result) {
        setState(() {
          query = result.recognizedWords;
          performSearch(query);
        });
      });
    }
  }

  void stopVoiceSearch() {
    speech.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Advanced Search'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {
              // Navigate to filter options
            },
          ),
          IconButton(
            icon: Icon(Icons.camera_alt),
            onPressed: () {
              // Implement image search logic
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for products...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: Icon(Icons.mic),
                  onPressed: startVoiceSearch,
                ),
              ),
              onChanged: (value) => setState(() => query = value),
              onSubmitted: performSearch,
            ),
          ),
          if (query.isEmpty)
            Wrap(
              spacing: 8.0,
              children: searchHistory.map((history) {
                return Chip(
                  label: Text(history),
                  onDeleted: () =>
                      setState(() => searchHistory.remove(history)),
                );
              }).toList(),
            )
          else if (results.isEmpty)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.search_off, size: 80, color: Colors.grey),
                  Text('No results found.',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Try a different search term.',
                      style: TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: results.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    child: ListTile(
                      title: Text(results[index]),
                      subtitle: Text('Top match for your search'),
                      trailing: Icon(Icons.favorite_border),
                      onTap: () {
                        // Add to favorites logic
                      },
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:retailer/components/network_image_with_loader.dart';
// import 'package:retailer/constants.dart';
//
// class  extends StatefulWidget {
//   const ({super.key});
//
//   @override
//   _State createState() => _State();
// }
//
// class _State extends State<> {
//   final TextEditingController _searchController = TextEditingController();
//   String query = '';
//   String selectedCategory = 'الكل';
//   double minPrice = 0.0;
//   double maxPrice = 1000.0;
//
//   // هذه هي البيانات الوهمية للمنتجات، يجب دمجها مع API
//   final List<Map<String, String>> productList = [
//     {
//       'name': 'منتج 1',
//       'image': 'https://i.imgur.com/dz0BBom.png',
//       'category': 'إلكترونيات',
//       'price': '50'
//     },
//     {
//       'name': 'منتج 2',
//       'image': 'https://i.imgur.com/dz0BBom.png',
//       'category': 'ملابس',
//       'price': '30'
//     },
//     {
//       'name': 'منتج 3',
//       'image': 'https://i.imgur.com/dz0BBom.png',
//       'category': 'منتجات غذائية',
//       'price': '15'
//     },
//     // المزيد من المنتجات هنا
//   ];
//
//   void _onSearchChanged(String value) {
//     setState(() {
//       query = value;
//     });
//   }
//
//   List<Map<String, String>> _filteredProducts() {
//     return productList.where((product) {
//       final matchQuery =
//           product['name']!.toLowerCase().contains(query.toLowerCase());
//       final matchCategory =
//           selectedCategory == 'الكل' || product['category'] == selectedCategory;
//       final price = double.parse(product['price']!);
//       final matchPrice = price >= minPrice && price <= maxPrice;
//       return matchQuery && matchCategory && matchPrice;
//     }).toList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('البحث'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.filter_list),
//             onPressed: () => showModalBottomSheet(
//               context: context,
//               builder: (_) => _buildFilterSheet(),
//             ),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // حقل البحث
//           Padding(
//             padding: const EdgeInsets.all(defaultPadding),
//             child: TextField(
//               controller: _searchController,
//               onChanged: _onSearchChanged,
//               decoration: InputDecoration(
//                 hintText: 'ابحث عن المنتجات...',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(defaultBorderRadious),
//                 ),
//               ),
//             ),
//           ),
//           // عرض النتائج
//           Expanded(
//             child: _filteredProducts().isEmpty
//                 ? const Center(child: Text('لا توجد نتائج'))
//                 : ListView.builder(
//                     itemCount: _filteredProducts().length,
//                     itemBuilder: (context, index) {
//                       final product = _filteredProducts()[index];
//                       return ListTile(
//                         leading: NetworkImageWithLoader(product['image']!),
//                         title: Text(product['name']!),
//                         subtitle: Text('السعر: \$${product['price']}'),
//                         trailing: Text(product['category']!),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // بناء شاشة الفلاتر
//   Widget _buildFilterSheet() {
//     return Padding(
//       padding: const EdgeInsets.all(defaultPadding),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'خيارات الفلاتر',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: defaultPadding),
//           // فئة البحث
//           const Text('الفئة'),
//           DropdownButton<String>(
//             value: selectedCategory,
//             onChanged: (newCategory) {
//               setState(() {
//                 selectedCategory = newCategory!;
//               });
//               Navigator.pop(context);
//             },
//             items: ['الكل', 'إلكترونيات', 'ملابس', 'منتجات غذائية']
//                 .map((category) {
//               return DropdownMenuItem<String>(
//                 value: category,
//                 child: Text(category),
//               );
//             }).toList(),
//           ),
//           const SizedBox(height: defaultPadding),
//           // نطاق السعر
//           const Text('نطاق السعر'),
//           Row(
//             children: [
//               Expanded(
//                 child: Text('الحد الأدنى: \$${minPrice.toStringAsFixed(2)}'),
//               ),
//               Expanded(
//                 child: Text('الحد الأقصى: \$${maxPrice.toStringAsFixed(2)}'),
//               ),
//             ],
//           ),
//           // تعديل Slider لحل المشكلة
//           RangeSlider(
//             min: 0.0,
//             max: 1000.0,
//             values: RangeValues(minPrice, maxPrice),
//             onChanged: (RangeValues values) {
//               setState(() {
//                 minPrice = values.start;
//                 maxPrice = values.end;
//               });
//             },
//           ),
//           const SizedBox(height: defaultPadding),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//               setState(() {}); // تحديث النتائج بعد الفلاتر
//             },
//             child: const Text('تطبيق الفلاتر'),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // import 'package:flutter/material.dart';
// // import 'package:retailer/components/buy_full_ui_kit.dart';
// //
// // class  extends StatefulWidget {
// //   const ({super.key});
// //
// //   @override
// //   State<> createState() => _State();
// // }
// //
// // class _State extends State<> {
// //   @override
// //   Widget build(BuildContext context) {
// //     return const BuyFullKit(
// //       images: [
// //         "assets/screens/SEARCH_1.png",
// //         "assets/screens/Search_2.png",
// //         "assets/screens/Search_3.png",
// //         "assets/screens/Search_4.png",
// //         "assets/screens/Search_5.png",
// //         "assets/screens/Search_6.png",
// //         "assets/screens/Search_7.png",
// //         "assets/screens/Search_8.png",
// //       ],
// //     );
// //   }
// // }
