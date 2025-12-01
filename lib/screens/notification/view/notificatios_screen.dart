import 'package:flutter/material.dart';
import 'package:retailer/screens/notification/view/enable_notification_screen.dart';
import 'package:retailer/screens/notification/view/no_notification_screen.dart';
import 'package:retailer/screens/notification/view/notification_options_screen.dart';

// class NotificationsScreen extends StatelessWidget {
//   const NotificationsScreen({super.key});

class NotificationMainScreen extends StatefulWidget {
  const NotificationMainScreen({super.key});

  @override
  State<NotificationMainScreen> createState() => _NotificationMainScreenState();
}

class _NotificationMainScreenState extends State<NotificationMainScreen> {
  bool notificationsEnabled = true;
  bool hasNotifications = false;

  @override
  Widget build(BuildContext context) {
    if (!notificationsEnabled) {
      return const EnableNotificationScreen();
    }

    if (!hasNotifications) {
      return const NoNotificationScreen();
    }

    return const NotificationOptionsScreen();
  }
}

// class NotificationOptionsScreen extends StatelessWidget {
//   const NotificationOptionsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('الإشعارات'),
//           backgroundColor: Colors.white,
//           centerTitle: true,
//           elevation: 0,
//           leading: IconButton(
//             icon: const Icon(Icons.arrow_back, color: Colors.black),
//             onPressed: () {
//               Navigator.pop(context);
//             },
//           ),
//           actions: const [
//             Padding(
//               padding: EdgeInsets.only(right: 16),
//               child: Center(
//                 child: Text(
//                   'إعادة ضبط',
//                   style: TextStyle(color: Colors.deepPurple),
//                 ),
//               ),
//             )
//           ],
//         ),
//         body: ListView(
//           padding: const EdgeInsets.all(16),
//           children: [
//             SwitchListTile.adaptive(
//               value: true,
//               onChanged: (val) {},
//               title: const Text('السماح بالإشعارات'),
//               activeColor: Colors.deepPurple,
//             ),
//             const Divider(),
//             _buildNotificationCard(
//               title: 'إشعارات الخصومات',
//               subtitle: 'نُعلمك عند توفر عروض أو خصومات مميزة.',
//               value: true,
//               onChanged: (val) {},
//             ),
//             _buildNotificationCard(
//               title: 'إشعارات المتاجر',
//               subtitle: 'تابع آخر العروض من متاجرك المفضلة.',
//               value: false,
//               onChanged: (val) {},
//             ),
//             _buildNotificationCard(
//               title: 'إشعارات النظام',
//               subtitle: 'تنبيهات متعلقة بتحديثات النظام.',
//               value: false,
//               onChanged: (val) {},
//             ),
//             _buildNotificationCard(
//               title: 'إشعارات الموقع',
//               subtitle: 'تنبيهات بناءً على موقعك الجغرافي.',
//               value: false,
//               onChanged: (val) {},
//             ),
//             _buildNotificationCard(
//               title: 'إشعارات الدفع',
//               subtitle: 'تذكيرات بالفواتير وعمليات الدفع.',
//               value: false,
//               onChanged: (val) {},
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNotificationCard({
//     required String title,
//     required String subtitle,
//     required bool value,
//     required Function(bool) onChanged,
//   }) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       color: Colors.deepPurple.shade50,
//       child: SwitchListTile.adaptive(
//         value: value,
//         onChanged: onChanged,
//         activeColor: Colors.deepPurple,
//         title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//         subtitle: Text(subtitle),
//       ),
//     );
//   }
// }
//
// class NoNotificationScreen extends StatelessWidget {
//   const NoNotificationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.purple,
//         foregroundColor: Colors.white,
//         centerTitle: true,
//         title: const Text("الاشعارات"),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 16.0),
//             child: Icon(Icons.more_vert),
//           )
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(
//               'assets/images/2.png',
//               height: 250,
//             ),
//             const SizedBox(height: 32),
//             const Text(
//               "لا يوجد اشعارات حاليا",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               "لا توجد إشعارات حالياً\nلم يتم إرسال أي إشعارات حتى الآن.\nسنقوم بإعلامك بكل جديد يخص العروض،\nالمنتجات، والمحتوى المهم بمجرد توفره.",
//               style: TextStyle(
//                 fontSize: 20,
//                 color: Colors.purpleAccent,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class EnableNotificationScreen extends StatelessWidget {
//   const EnableNotificationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text('الإشعارات'),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 16),
//             child: Icon(Icons.more_vert),
//           )
//         ],
//       ),
//       body: Stack(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 24),
//                 Image.asset(
//                   'assets/images/2.png',
//                   height: 250,
//                 ),
//                 const SizedBox(height: 32),
//                 const Text(
//                   'تم إيقاف الإشعارات حالياً',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'تفعيل الإشعارات يتيح لنا إرسال معلومات حول منتجاتنا الجديدة، العروض، الفعاليات والمزيد!',
//                   style: TextStyle(fontSize: 14, color: Colors.purpleAccent),
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const NotificationMainScreen(),
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.purple,
//                   minimumSize: const Size(double.infinity, 50),
//                 ),
//                 child: const Text(
//                   'تفعيل الإشعارات',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w100,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
