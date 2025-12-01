// import 'package:flutter/material.dart';
//
// class AddReviewRate extends StatelessWidget {
//   const AddReviewRate({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'إضافة مراجعة',
//           textDirection: TextDirection.rtl,
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     width: 60,
//                     height: 60,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Icon(Icons.image, size: 40, color: Colors.grey),
//                   ),
//                   SizedBox(width: 10),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'اسم المنتج',
//                         textDirection: TextDirection.rtl,
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                       Text(
//                         'تطبيق Retailer',
//                         textDirection: TextDirection.rtl,
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),
//               Text(
//                 'تقييمك العام:',
//                 textDirection: TextDirection.rtl,
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//               Row(
//                 children: List.generate(5, (index) {
//                   return IconButton(
//                     icon: Icon(Icons.star_border, color: Colors.yellow),
//                     onPressed: () {
//                       // إضافة الإجراء لتحديد التقييم
//                     },
//                   );
//                 }),
//               ),
//               SizedBox(height: 20),
//               Text(
//                 'عنوان المراجعة:',
//                 textDirection: TextDirection.rtl,
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//               TextField(
//                 decoration: InputDecoration(
//                   hintText: 'أدخل عنوان المراجعة هنا',
//                   border: OutlineInputBorder(),
//                 ),
//                 textDirection: TextDirection.rtl,
//                 maxLength: 50,
//               ),
//               SizedBox(height: 20),
//               Text(
//                 'تفاصيل المراجعة:',
//                 textDirection: TextDirection.rtl,
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//               TextField(
//                 decoration: InputDecoration(
//                   hintText: 'اكتب ملاحظاتك عن المنتج هنا...',
//                   border: OutlineInputBorder(),
//                 ),
//                 textDirection: TextDirection.rtl,
//                 maxLines: 5,
//               ),
//               SizedBox(height: 20),
//               Row(
//                 children: [
//                   Text(
//                     'هل توصي بهذا المنتج؟',
//                     textDirection: TextDirection.rtl,
//                   ),
//                   Spacer(),
//                   Switch(
//                     value: false,
//                     onChanged: (value) {
//                       // إضافة الإجراء لتغيير التوصية
//                     },
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // إضافة الإجراء لإرسال المراجعة
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
//                   ),
//                   child: Text(
//                     'إرسال المراجعة',
//                     textDirection: TextDirection.rtl,
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
