import 'package:flutter/material.dart';
import 'package:retailer/constants.dart';
import 'package:retailer/screens/product/views/product_details_screen.dart';

class SecondaryProductCard1 extends StatelessWidget {
  final String image;
  final String brandName;
  final String title;
  final int dicountpercent;
  final VoidCallback press;

  const SecondaryProductCard1({
    Key? key,
    required this.image,
    required this.brandName,
    required this.title,
    required this.dicountpercent,
    required this.press,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Card(
        elevation: 4, // تأثير الظل
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(defaultPadding),
        ),
        // نستخدم SizedBox لتحديد أبعاد البطاقة وتفادي الـ overflow
        child: SizedBox(
          width: 160, // عرض البطاقة ثابت
          height: 200, // ارتفاع ثابت لضمان عدم تجاوز العناصر للمساحة
          child: Padding(
            padding: const EdgeInsets.all(defaultPadding / 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // عرض الصورة في الأعلى مع تحديد ارتفاعها وثبات الحدود الدائرية
                ClipRRect(
                  borderRadius: BorderRadius.circular(defaultPadding),
                  child: Image.network(
                    image,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 4),
                // نستخدم Flexible لضمان أن نص اسم المنتج لا يتسبب في تجاوز المساحة
                Flexible(
                  child: Text(
                    brandName,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 2),
                // وصف المنتج داخل Flexible مع تحديد maxLines للتقليص في حال زيادة النص
                Flexible(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 2),
                // عرض نسبة الخصم إن وجدت داخل Flexible لضبط المساحة
                if (dicountpercent > 0)
                  Flexible(
                    child: Text(
                      "$dicountpercent% خصم",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
