import 'package:flutter/material.dart';
import 'package:retailer/constants.dart';

import 'components/prederence_list_tile.dart';

class PreferencesScreen extends StatelessWidget {
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تفضيلات الكوكيز"),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text("إعادة تعيين"),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: defaultPadding),
        child: Column(
          children: [
            PreferencesListTile(
              titleText: "التحليلات",
              subtitleTxt:
                  "تساعدنا ملفات تعريف الارتباط التحليلية على تحسين تطبيقنا من خلال جمع المعلومات وتقديم تقارير حول كيفية استخدامك له. إنها تجمع المعلومات بطريقة لا تحدد أي شخص بشكل مباشر.",
              isActive: true,
              press: () {},
            ),
            const Divider(height: defaultPadding * 2),
            PreferencesListTile(
              titleText: "التخصيص",
              subtitleTxt:
                  "تجمع ملفات تعريف الارتباط للتخصيص معلومات حول استخدامك لهذا التطبيق من أجل عرض المحتوى والتجربة التي تناسبك.",
              isActive: false,
              press: () {},
            ),
            const Divider(height: defaultPadding * 2),
            PreferencesListTile(
              titleText: "التسويق",
              subtitleTxt:
                  "تجمع ملفات تعريف الارتباط للتسويق معلومات حول استخدامك لهذا التطبيق وتطبيقات أخرى لتمكين عرض الإعلانات والتسويق الذي هو أكثر صلة بك.",
              isActive: false,
              press: () {},
            ),
            const Divider(height: defaultPadding * 2),
            PreferencesListTile(
              titleText: "ملفات تعريف الارتباط لوسائل التواصل الاجتماعي",
              subtitleTxt:
                  "تم تعيين هذه الملفات من قبل مجموعة من خدمات وسائل التواصل الاجتماعي التي أضفناها إلى الموقع لتمكينك من مشاركة محتوى الموقع مع أصدقائك وشبكاتك.",
              isActive: false,
              press: () {},
            ),
          ],
        ),
      ),
    );
  }
}
