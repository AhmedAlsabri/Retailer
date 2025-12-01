import 'package:flutter/material.dart';

import '../../../constants.dart';

class ProductReturnsScreen extends StatelessWidget {
  const ProductReturnsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl, // تحديد اتجاه النصوص
          child: Column(
            children: [
              const SizedBox(height: defaultPadding),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: defaultPadding / 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 40), // فراغ على اليسار
                    Text(
                      "الإرجاع",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(
                      width: 40,
                      child: BackButton(), // زر الرجوع على اليمين في RTL
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(defaultPadding),
                child: Text(
                  "الإرجاع والتبديل مجانيان ومُسبق الدفع للطلبات المشحونة داخل الولايات المتحدة. يمكنك استرداد أموالك بشكل أسرع من خلال الإرجاع عبر الإنترنت وطباعة ملصق إرجاع مدفوع مسبقًا مجانًا! يمكنك إرجاع أو استبدال أي منتج غير مستخدم أو معيب عن طريق البريد أو في أحد متاجرنا في الولايات المتحدة أو كندا. لا يمكن إلغاء أو استبدال أو إرجاع المنتجات المصنوعة حسب الطلب.",
                  textAlign: TextAlign.right, // محاذاة إلى اليمين
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
