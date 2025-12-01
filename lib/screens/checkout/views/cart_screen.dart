import 'package:flutter/material.dart';
import 'package:retailer/components/network_image_with_loader.dart';
import 'package:retailer/core/models/order_model.dart';
import 'package:retailer/core/models/user_model.dart';
import 'package:retailer/core/services/category_api.dart';
import 'package:retailer/core/services/order_api.dart';
import 'package:retailer/core/services/wholesaler_api.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart'; // استيراد مكتبة url_launcher
// المتغيرات العالمية
String? phoneNumber = (sections.isNotEmpty) ? sections.first.phone : null;
String message = "قائمة الطلبات:\n";
final WholesalerApi _apiService2 = WholesalerApi();
List<WholesalerModel> sections = [];
class CartItem {
  final String name;
  final String brand;
  final double originalPrice;
  final double discountedPrice;
  int quantity; // تمت إعادة تسمية "quentity" إلى "quantity" للتوحيد

  CartItem({
    required this.name,
    required this.brand,
    required this.originalPrice,
    required this.discountedPrice,
    this.quantity = 1,
  });
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final ApiOrderService _apiService = ApiOrderService();
  final List<OrderModel> _orders = [];
  List<OrderModel> cartItems = [];

  Future<void> fetchOrders() async {
    try {
      final orders = await _apiService.fetchOrders();
      print("Fetched Orders Successfully");
      cartItems = orders.map((order) => OrderModel.fromJson(order)).toList();
      print("تم جلب الطلب رقم: ${cartItems.isNotEmpty ? cartItems[0].idOrder : 'لا يوجد طلب'}");
    } catch (e) {
      print("Error fetching orders: $e");
    }
  }

  double get totalPrice {
    // تأكد من استخدام الخاصية الصحيحة للمنتج، حيث أنه في كلاس OrderModel قد تكون الخاصية مختلفة
    return cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quentity) // إذا كانت الخاصية في OrderModel لا تزال تسمى quentity
    );
  }

  void increaseQuantity(int index) {
    setState(() {
      cartItems[index].quentity++; // تأكد من اسم الخاصية، هل هي quentity أم quantity
    });
  }

  void decreaseQuantity(int index) {
    setState(() {
      if (cartItems[index].quentity > 1) {
        cartItems[index].quentity--;
      }
    });
  }

  // دالة حذف عنصر محدد من السلة
  // void removeItem(int index) {
  //   setState(() {
  //     cartItems.removeAt(index);
  //   });
  // }
 // ✅ حذف طلب
Future<void> removeItem(int id) async {
  print("Deleting Order with ID = $id");
  await _apiService.deleteOrder(id);
  
  setState(() {
    cartItems.removeWhere((item) => item.idOrder == id);
  });
}

  Future<void> submitOrder() async {
    if (cartItems.isEmpty) return;

    // بناء نص الرسالة بناءً على الطلبات
    message = "قائمة الطلبات:\n";
    for (var item in cartItems) {
      message += "المنتج: ${item.productName ?? "غير محدد"}, الكمية: ${item.quentity ?? 0}\n";
    }

    // إنشاء رابط واتساب مع ترميز الرسالة
    final url = "whatsapp://send?phone='+967'+$phoneNumber&text=$message";
    await launchUrlString(url);

    // بعد ارسال الطلب نقوم بحذف كل المنتجات من السلة
    setState(() {
      cartItems.clear();
    });
  }

  void _showAddDialog() {
    // إعادة تعيين المتحكمات والمتغيرات عند فتح النافذة
    fetchWholesalersforphonorder();
    phoneNumber = (sections.isNotEmpty) ? sections.first.phone : null;

    // المتغير المحلي لاختيار القسم
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: AlertDialog(
              title: const Row(
                children: [
                  SizedBox(width: 8),
                  Text("قم باخيار التاجر"),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('مرحباء عزيزي العميل :'),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      value: int.parse(phoneNumber!),
                      decoration: const InputDecoration(
                        labelText: 'قم باختيار التاجر ',
                        border: OutlineInputBorder(),
                      ),
                      items: sections
                          .map((section) => DropdownMenuItem<int>(
                                value: int.parse(section.phone),
                                child: Text(section.nametrading),
                              ))
                          .toList(),
                      onChanged: (value) {
                        setStateDialog(() {
                          phoneNumber = value.toString();
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("إلغاء"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () {
                    submitOrder();
                  },
                  child: const Text("ارسال الطلب",
                      style: TextStyle(color: Color.fromARGB(255, 217, 210, 218))),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  Future<void> fetchWholesalersforphonorder() async {
    final wholesalersData = await _apiService2.fetchWholesalersforphonorder();
    sections = wholesalersData.map((data) => WholesalerModel.fromJson(data)).toList();
  }

  @override
  Widget build(BuildContext context) {
    // يُفضل استدعاء fetchOrders في initState بدلاً من build لتجنب استدعاءات متكررة
    fetchOrders();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(

       appBar: AppBar(
  title: const Text("مراجعة الطلب"),
  centerTitle: true,
  backgroundColor: Colors.teal, // إضافة اللون البنفسجي
),

      
        body: cartItems.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/empty_cart.png', width: 250),
                    SizedBox(height: 20),
                    Text(
                      'عربة تسوقك فارغة',
                      style: TextStyle(fontSize: 24, color: Colors.grey),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'يمكنك إضافة منتجات من المتجر',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // صورة المنتج
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.grey.shade200,
                                ),
                                child: Stack(
                                  children: [
                                    NetworkImageWithLoader(item.fullImageUrl)
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              // تفاصيل المنتج
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.productName!,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    
                                    const SizedBox(height: 8),
                                    // يمكنك إضافة تفاصيل إضافية هنا
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              // خيارات الكمية وعملية حذف العنصر
                              Column(

                                children: [
                                  
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: () => increaseQuantity(index),
                                  ),
                                  Text("${item.quentity}",
                                      style: const TextStyle(fontSize: 16)),
                                  IconButton(
                                    icon:
                                        const Icon(Icons.remove_circle_outline),
                                    onPressed: () => decreaseQuantity(index),
                                  ),
                                  
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    
             onPressed: () {
  final id = cartItems[index].idOrder;
  if (id != null) {
    removeItem(id);
  } else {
    print("المعرف غير متوفر لهذا الطلب");
  }
},

             
                                   
                                  ),
                                ],
                             
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  // ملخص الطلب مع زر ارسال الطلب
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      border: const Border(
                          top: BorderSide(color: Colors.grey)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (cartItems.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Divider(),
                                SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'المجموع:',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${cartItems.length} منتجات',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _showAddDialog,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(16),
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text("ارسال الطلب"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    fetchOrders();
    // يمكنك استدعاء fetchWholesalersforphonorder هنا إن أردت تحميلها مع بدء الصفحة
  }
}






// import 'package:flutter/material.dart';
// import 'package:retailer/components/network_image_with_loader.dart';
// import 'package:retailer/core/models/order_model.dart';
// import 'package:retailer/core/models/user_model.dart';
// import 'package:retailer/core/services/category_api.dart';
// import 'package:retailer/core/services/order_api.dart';
// import 'package:retailer/core/services/wholesaler_api.dart';
// import 'package:url_launcher/url_launcher.dart';
//  import 'package:url_launcher/url_launcher_string.dart';  // استيراد مكتبة url_launcher
// String? phoneNumber =(sections.isNotEmpty) ? sections.first.phone : null;

//  String message = "قائمة الطلبات:\n";
//   final WholesalerApi _apiService2 = WholesalerApi();
//    List<WholesalerModel> sections=[];

// class CartItem {
//   final String name;
//   final String brand;
//   final double originalPrice;
//   final double discountedPrice;
//   int quantity;  // يمكنك إعادة تسمية "quentity" إلى "quantity" لتوحيد التسميات

//   CartItem({
//     required this.name,
//     required this.brand,
//     required this.originalPrice,
//     required this.discountedPrice,
//     this.quantity = 1,
//   });
// }
 
// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});

//   @override
//   _CartScreenState createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   final ApiOrderService _apiService = ApiOrderService();
//   final List<OrderModel> _orders = [];
//   List<OrderModel> cartItems = [];

//   Future<void> fetchOrders() async {
//     try {
//       final orders = await _apiService.fetchOrders();
//       print("Fetched Orders Successfully");
//       cartItems = orders.map((order) => OrderModel.fromJson(order)).toList();
//       print("تم جلب الطلب رقم: ${cartItems.isNotEmpty ? cartItems[0].idOrder : 'لا يوجد طلب'}");
//     } catch (e) {
//       print("Error fetching orders: $e");
//     }
//   }

//   double get totalPrice {
//     // تأكد من استخدام الخاصية الصحيحة للمنتج، حيث أنه في كلاس OrderModel قد تكون الخاصية مختلفة
//     return cartItems.fold(
//       0,
//       (sum, item) => sum + (item.price * item.quentity) // إذا كانت الخاصية "quentity" موجودة في OrderModel
//     );
//   }

//   void increaseQuantity(int index) {
//     setState(() {
//       cartItems[index].quentity++;  // تأكد من اسم الخاصية، هل هي quentity أم quantity
//     });
//   }

// void _showAddDialog() {
//     // إعادة تعيين المتحكمات والمتغيرات عند فتح النافذة
//             fetchWholesalersforphonorder();
//     phoneNumber =(sections.isNotEmpty) ? sections.first.phone : null;

//     // المتغير المحلي لاختيار القسم
//     showDialog(
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(builder: (context, setStateDialog) {
//           return Directionality(
//             textDirection: TextDirection.rtl,
//             child: AlertDialog(
//               title: const Row(
//                 children: [
//                   SizedBox(width: 8),
//                   Text("قم باخيار التاجر"),
//                 ],
//               ),
//               content: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // اختيار الصورة
                    
//                     // اسم الفئة
//                     Text( 'مرحباء عزيزي العميل :'),
//                     const SizedBox(height: 16),
//                     // اختيار القسم
//                     DropdownButtonFormField<int>(
//                       value: int.parse(phoneNumber!),
//                       decoration: const InputDecoration(
//                         labelText: 'قم باختيار التاجر ',
//                         border: OutlineInputBorder(),
//                       ),
//                       items: sections
//                           .map((section) => DropdownMenuItem<int>(
//                                 value:int.parse(section.phone),
//                                 child: Text(section.nametrading),
//                               ))
//                           .toList(),
//                       onChanged: (value) {
//                         setStateDialog(() {
//                           phoneNumber = value.toString();

                          
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text("إلغاء"),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                   ),
//                   onPressed: () {
                   
//                    submitOrder() ;
//                    },
//                   child: const Text("ارسال الطلب",
//                       style: TextStyle(color: Colors.white)),
//                 ),
//               ],
//             ),
//           );
//         });
//       },
//     );
//   }
//   Future<void> fetchWholesalersforphonorder() async {
//    // try {
//       final wholesalersData = await _apiService2.fetchWholesalersforphonorder();
//       sections= wholesalersData
//           .map((data) => WholesalerModel.fromJson(data))
//           .toList();
//         //  print("fgffffffffffffffffffffffffffffff");
//     // } catch (e) {
//     //   print("Error: $e");
//     // }
//   }
 
//   void decreaseQuantity(int index) {
//     setState(() {
//       if (cartItems[index].quentity > 1) {
//         cartItems[index].quentity--;
//       }
//     });
//   }

//   Future<void> submitOrder() async {
//     if (cartItems.isEmpty) return;

//     // بناء نص الرسالة بناءً على الطلبات
//      message = "قائمة الطلبات:\n";
//     for (var item in cartItems) {
//       // افترضنا أن OrderModel يحتوي على productName وquentity
//      // message += "المنتج: ${item.productName}, الكمية: ${item.quentity}\n";
//       message += "المنتج: ${item.productName ?? "غير محدد"}, الكمية: ${item.quentity ??0}\n";

//     }

//     // إنشاء رابط واتساب مع ترميز الرسالة
    
    
// // fetchWholesalersforphonorder
//     final url = "whatsapp://send?phone='+967'+$phoneNumber&text=$message";
//           await launchUrlString(url);

    
//     // التحقق من إمكانية فتح الرابط
//     // if (await canLaunchUrlString(url)) {
//     //   await launchUrlString(url);
//     // } else {
//     //  // message += "المنتج: ${item.prod   uctName ?? "غير محدد"}, الكمية: ${item.quentity ?? 0}\n";

//     //   // في حال تع`ذر فتح واتساب، يتم عرض رسالة خطأ
//     //   ScaffoldMessenger.of(context).showSnackBar(
//     //     SnackBar(content: Text("لا يمكن فتح واتساب"))
//     //   );
//     // }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // يُفضل استدعاء fetchOrders في initState بدلاً من build لتجنب استدعاءات متكررة
//     fetchOrders();
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("مراجعة الطلب"),
//           centerTitle: true,
//         ),
//         body: cartItems.isEmpty
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Image.asset('assets/images/empty_cart.png', width: 250),
//                   SizedBox(height: 20),
//                   Text(
//                     'عربة تسوقك فارغة',
//                     style: TextStyle(fontSize: 24, color: Colors.grey),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     'يمكنك إضافة منتجات من المتجر',
//                     style: TextStyle(fontSize: 16, color: Colors.grey[600]),
//                   ),
//                 ],
//               ),
//             )
//           : Column(
//           children: [
//             Expanded(
//               child: ListView.builder(
//                 padding: const EdgeInsets.all(12),
//                 itemCount: cartItems.length,
//                 itemBuilder: (context, index) {
//                   final item = cartItems[index];
//                   return Container(
//                     margin: const EdgeInsets.only(bottom: 12),
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.shade300,
//                           blurRadius: 6,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // صورة المنتج
//                         Container(
//                           width: 80,
//                           height: 80,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             color: Colors.grey.shade200,
//                           ),
//                           child: Stack(
//                             children: [
//                               NetworkImageWithLoader(item.fullImageUrl)
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         // تفاصيل المنتج
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 item.productName!,
//                                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                               ),
//                               const SizedBox(height: 8),
//                               // يمكنك إضافة تفاصيل إضافية هنا
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         // خيارات الكمية
//                         Column(
//                           children: [
//                             IconButton(
//                               icon: const Icon(Icons.add_circle_outline),
//                               onPressed: () => increaseQuantity(index),
//                             ),
//                             Text("${item.quentity}", style: const TextStyle(fontSize: 16)),
//                             IconButton(
//                               icon: const Icon(Icons.remove_circle_outline),
//                               onPressed: () => decreaseQuantity(index),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//             // ملخص الطلب
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 border: const Border(top: BorderSide(color: Colors.grey)),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // const Text(
//                   //   "ملخص الطلب",
//                   //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   // ),
//                   // const SizedBox(height: 8),
//                   // Text("الإجمالي: ${totalPrice.toStringAsFixed(2)} ر.س"),
//                 if (cartItems.isNotEmpty)
//   Padding(
//     padding: EdgeInsets.all(16),
//     child: Column(
//       children: [
//         Divider(),
//         SizedBox(height: 8),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'المجموع:',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text(
//               '${cartItems.length} منتجات',
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.grey[700],
//               ),
//             ),
//           ],
//         ),
//       ],
//     ),
//   ),

// //                         SizedBox(height: 16),
// //                
//                   const SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed:   _showAddDialog,
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.all(16),
//                       backgroundColor: Colors.teal,
//                       foregroundColor: Colors.white,
//                     ),
//                     child: const Text("ارسال الطلب"),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchOrders();
//       //  fetchWholesalersforphonorder();

    
//       // استدعاء جلب الطلبات مرة واحدة عند بدء الصفحة
//   }
// }