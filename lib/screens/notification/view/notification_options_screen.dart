import 'package:flutter/material.dart';

class NotificationOptionsScreen extends StatelessWidget {
  const NotificationOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الإشعارات'),
          backgroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context); // يرجع للصفحة السابقة
            },
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  'إعادة ضبط',
                  style: TextStyle(color: Colors.deepPurple),
                ),
              ),
            )
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile.adaptive(
              value: true,
              onChanged: (val) {},
              title: const Text('السماح بالإشعارات'),
              activeColor: Colors.deepPurple,
            ),
            const Divider(),
            _buildNotificationCard(
              title: 'إشعارات الخصومات',
              subtitle: 'نُعلمك عند توفر عروض أو خصومات مميزة.',
              value: true,
              onChanged: (val) {},
            ),
            _buildNotificationCard(
              title: 'إشعارات المتاجر',
              subtitle: 'تابع آخر العروض من متاجرك المفضلة.',
              value: false,
              onChanged: (val) {},
            ),
            _buildNotificationCard(
              title: 'إشعارات النظام',
              subtitle: 'تنبيهات متعلقة بتحديثات النظام.',
              value: false,
              onChanged: (val) {},
            ),
            _buildNotificationCard(
              title: 'إشعارات الموقع',
              subtitle: 'تنبيهات بناءً على موقعك الجغرافي.',
              value: false,
              onChanged: (val) {},
            ),
            _buildNotificationCard(
              title: 'إشعارات الدفع',
              subtitle: 'تذكيرات بالفواتير وعمليات الدفع.',
              value: false,
              onChanged: (val) {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationCard({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: Colors.deepPurple.shade50,
      child: SwitchListTile.adaptive(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.deepPurple,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
