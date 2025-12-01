import 'package:flutter/material.dart';

class CancelOrderScreen extends StatelessWidget {
  const CancelOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إلغاء الطلب',
          textDirection: TextDirection.rtl,
        ),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'رقم الطلب: #FDS639820',
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              'تاريخ الطلب: 1 يونيو 2021',
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 8),
            Text(
              'المرحلة الحالية: قيد المعالجة',
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 16),
            ),
            Divider(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'السبب الرئيسي للرغبة في الإلغاء:',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  _buildReasonOption(context, 'التكلفة مرتفعة جداً'),
                  _buildReasonOption(context, 'وجدت منتجاً آخر يلبي احتياجي'),
                  _buildReasonOption(context, 'لا أستخدم المنتج كثيراً'),
                  _buildReasonOption(context, 'أسباب أخرى'),
                ],
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Handle cancel action
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text(
                'إلغاء الطلب',
                textDirection: TextDirection.rtl,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReasonOption(BuildContext context, String text) {
    return ListTile(
      title: Text(
        text,
        textDirection: TextDirection.rtl,
      ),
      trailing: Radio(
        value: text,
        groupValue: null,
        onChanged: (value) {
          // Handle selection
        },
      ),
    );
  }
}
