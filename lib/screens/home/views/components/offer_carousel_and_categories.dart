import 'package:flutter/material.dart';

import '../../../../constants.dart';
import 'categories.dart';
import 'offers_carousel.dart';

class OffersCarouselAndCategories extends StatelessWidget {
  const OffersCarouselAndCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // تحويل النص إلى من اليمين لليسار
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // أثناء التحميل استخدم 👇
          // const OffersSkelton(),
          const OffersCarousel(),
          const SizedBox(height: defaultPadding / 2),
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Text(
              "الفئات", // الترجمة
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          // أثناء التحميل استخدم 👇
          // const CategoriesSkelton(),
          const Categories(),
        ],
      ),
    );
  }
}
