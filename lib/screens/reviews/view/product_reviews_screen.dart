import 'package:flutter/material.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'التقييمات',
          textDirection: TextDirection.rtl,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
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
              'تقييم عام: 4.6 / 5',
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'بناءً على 120 تقييمًا',
              textDirection: TextDirection.rtl,
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.star, color: Colors.yellow),
                Icon(Icons.star, color: Colors.yellow),
                Icon(Icons.star, color: Colors.yellow),
                Icon(Icons.star, color: Colors.yellow),
                Icon(Icons.star_half, color: Colors.yellow),
              ],
            ),
            SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildReviewTile(
                    name: 'أرمان روكني',
                    time: '36 ثانية مضت',
                    rating: 4,
                    comment:
                        'قبعة رمادية رائعة من القماش الناعم. بشراء منتجات القطن من لينديكس، تكون أكثر مسؤولية.',
                  ),
                  _buildReviewTile(
                    name: 'سبيدة موسوي',
                    time: '2 ساعة مضت',
                    rating: 4,
                    comment:
                        'قبعة رمادية رائعة من القماش الناعم. بشراء منتجات القطن من لينديكس، تكون أكثر مسؤولية.',
                  ),
                  _buildReviewTile(
                    name: 'أفشين موسوي',
                    time: '24 ساعة مضت',
                    rating: 5,
                    comment: 'منتج ممتاز! الجودة عالية جدًا.',
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => AddReviewRate()),
                  );
                },
                child: Text(
                  'إضافة مراجعة',
                  textDirection: TextDirection.rtl,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewTile({
    required String name,
    required String time,
    required int rating,
    required String comment,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey.shade300,
                  child: Text(
                    name.substring(0, 1),
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      time,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  children: List.generate(
                    rating,
                    (index) => Icon(Icons.star, color: Colors.yellow),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              comment,
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}

class AddReviewRate extends StatelessWidget {
  const AddReviewRate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'إضافة مراجعة',
          textDirection: TextDirection.rtl,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.image, size: 40, color: Colors.grey),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'اسم المنتج',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'تطبيق Retailer',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'تقييمك العام:',
                textDirection: TextDirection.rtl,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Row(
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(Icons.star_border, color: Colors.yellow),
                    onPressed: () {
                      // إضافة الإجراء لتحديد التقييم
                    },
                  );
                }),
              ),
              SizedBox(height: 20),
              Text(
                'عنوان المراجعة:',
                textDirection: TextDirection.rtl,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: 'أدخل عنوان المراجعة هنا',
                  border: OutlineInputBorder(),
                ),
                textDirection: TextDirection.rtl,
                maxLength: 50,
              ),
              SizedBox(height: 20),
              Text(
                'تفاصيل المراجعة:',
                textDirection: TextDirection.rtl,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: 'اكتب ملاحظاتك عن المنتج هنا...',
                  border: OutlineInputBorder(),
                ),
                textDirection: TextDirection.rtl,
                maxLines: 5,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'هل توصي بهذا المنتج؟',
                    textDirection: TextDirection.rtl,
                  ),
                  Spacer(),
                  Switch(
                    value: false,
                    onChanged: (value) {
                      // إضافة الإجراء لتغيير التوصية
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // إضافة الإجراء لإرسال المراجعة
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  child: Text(
                    'إرسال المراجعة',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
