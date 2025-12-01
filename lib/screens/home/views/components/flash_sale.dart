import 'package:flutter/material.dart';
import 'package:retailer/components/Banner/M/banner_m_with_counter.dart';
import 'package:retailer/components/product/secondary_cart1.dart';
import 'package:retailer/route/route_constants.dart';
import 'package:retailer/screens/product/views/product_details_screen.dart';
import 'package:retailer/components/product/secondary_cart1.dart';

import '../../../../constants.dart';
import '../../../../models/product_model.dart';

class FlashSale extends StatelessWidget {
  const FlashSale({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // لدعم العربية
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // أثناء التحميل استخدم:
          // const BannerMWithCounterSkelton(),
          BannerMWithCounter(
            duration: const Duration(hours: 8),
            text: "تخفيضات كبرى \nخصم 50٪", // ترجمة العنوان
            press: () {},
          ),
          const SizedBox(height: defaultPadding / 2),
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Text(
              "عروض فلاش", // ترجمة العنوان
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          // أثناء التحميل استخدم:
          // const ProductsSkelton(),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: demoFlashSaleProducts.length,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.only(
                  right: defaultPadding,
                  left: index == demoFlashSaleProducts.length -1
                      ? defaultPadding
                      : 0,//ProductCard
                ),
                child:SecondaryProductCard1 (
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
