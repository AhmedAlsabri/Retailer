import 'package:flutter/material.dart';
import 'package:retailer/components/product/secondary_cart1.dart';
import 'package:retailer/models/product_model.dart';
import 'package:retailer/screens/product/views/product_details_screen.dart';
import '../../../../constants.dart';

class PopularProducts extends StatelessWidget {
  const PopularProducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // استدعاء لجلب المنتجات – تأكد من تنفيذ الدالة fetchProducts بالشكل المناسب في مكان آخر
    fetchProducts();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: defaultPadding / 2),
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Text(
              "المنتجات الشائعة",
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          // أثناء التحميل يمكنك عرض Widget للتلميح LoadingSkeleton هنا
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: demoPopularProducts.length,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.only(
                  right: defaultPadding,
                  left: index == demoPopularProducts.length - 1
                      ? defaultPadding
                      : 0,
                ),
                child: SecondaryProductCard1(
                  image: demoPopularProducts[index].fullImageUrl,
                  brandName: demoPopularProducts[index].name,
                  title: demoPopularProducts[index].descrption,
                  dicountpercent: demoPopularProducts[index].idPro,
                  press: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailsScreen(
                          demoPopularProducts[index].fullImageUrl,
                          demoPopularProducts[index].name,
                          demoPopularProducts[index].descrption,
                          demoPopularProducts[index].idPro,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
