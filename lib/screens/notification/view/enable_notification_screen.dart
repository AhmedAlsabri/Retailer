import 'package:flutter/material.dart';
import 'package:retailer/screens/notification/view/no_notification_screen.dart';

class EnableNotificationScreen extends StatelessWidget {
  const EnableNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationScreen();
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text('الإشعارات'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.more_vert),
          )
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Image.asset(
                  'assets/images/2.png',
                  height: 250,
                ),
                const SizedBox(height: 32),
                const Text(
                  'تم إيقاف الإشعارات حالياً',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'تفعيل الإشعارات يتيح لنا إرسال معلومات حول منتجاتنا الجديدة، العروض، الفعاليات والمزيد!',
                  style: TextStyle(fontSize: 14, color: Colors.purpleAccent),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const NoNotificationScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'تفعيل الإشعارات',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w100),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
