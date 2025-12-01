import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الطلبات', textDirection: TextDirection.rtl),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'ابحث عن طلب...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.filter_list),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              textDirection: TextDirection.rtl,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildOrderStatusRow(
                      'في انتظار الدفع', 0, Colors.orange, Icons.payment),
                  _buildOrderStatusRow(
                      'قيد المعالجة', 1, Colors.blue, Icons.hourglass_empty),
                  _buildOrderStatusRow(
                      'تم التوصيل', 5, Colors.green, Icons.local_shipping),
                  _buildOrderStatusRow(
                      'تم الإرجاع', 3, Colors.red, Icons.shopping_cart),
                  _buildOrderStatusRow('ملغي', 2, Colors.grey, Icons.cancel),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderStatusRow(
      String status, int count, Color color, IconData icon) {
    return ListTile(
      leading: Icon(icon),
      title: Text(status, textDirection: TextDirection.rtl),
      trailing: CircleAvatar(
        backgroundColor: color,
        child: Text(
          count.toString(),
          style: TextStyle(color: Colors.white),
        ),
      ),
      onTap: () {
        // Handle tap
      },
    );
  }
}
