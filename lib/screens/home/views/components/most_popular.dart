import 'package:flutter/material.dart';
import 'package:retailer/components/product/secondary_product_card.dart';
import 'package:retailer/models/product_model.dart';
import 'package:retailer/screens/product/views/product_details_screen.dart';

import '../../../../constants.dart';




class MostPopular extends StatelessWidget {
  const MostPopular({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    
    return Directionality(
      textDirection: TextDirection.rtl, // التحويل للغة العربية
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: defaultPadding / 2),
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Text(
              "الأكثر شهرة", // الترجمة
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          // أثناء التحميل استخدم 👇
          // SeconderyProductsSkelton(),
          SizedBox(
            height: 114,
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
                child: SecondaryProductCard(
                  image: demoPopularProducts[index].fullImageUrl,
                    brandName: demoPopularProducts[index].name,
                    title: demoPopularProducts[index].descrption,
                    // price: demoPopularProducts[index].idWho.toDouble(),
                    // priceAfetDiscount: demoPopularProducts[index].idCateg.toDouble(),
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
          )
        ],
      ),
    );
  }
}
