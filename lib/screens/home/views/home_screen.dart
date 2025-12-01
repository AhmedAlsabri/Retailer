import 'package:flutter/material.dart';
import 'package:retailer/components/Banner/S/banner_s_style_1.dart';
import 'package:retailer/components/Banner/S/banner_s_style_5.dart';
import 'package:retailer/constants.dart';
import 'package:retailer/route/route_constants.dart';

import 'components/best_sellers.dart';
import 'components/flash_sale.dart';
import 'components/most_popular.dart';
import 'components/offer_carousel_and_categories.dart';
import 'components/popular_products.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // لتفعيل النصوص من اليمين إلى اليسار
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: OffersCarouselAndCategories()),
              const SliverToBoxAdapter(child: PopularProducts()),
              const SliverPadding(
                padding: EdgeInsets.symmetric(vertical: defaultPadding * 1.5),
                sliver: SliverToBoxAdapter(child: FlashSale()),
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    // أثناء التحميل 👇
                    // const BannerMSkelton(),
                    BannerSStyle1(
                      title: "وصل حديثًا",
                      subtitle: "عرض خاص",
                      discountParcent: 50,
                      press: () {
                        Navigator.pushNamed(context, onSaleScreenRoute);
                      },
                    ),
                    const SizedBox(height: defaultPadding / 4),
                  ],
                ),
              ),
              // const SliverToBoxAdapter(child: BestSellers()),
              const SliverToBoxAdapter(child: MostPopular()),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: defaultPadding * 1.5),
                    const SizedBox(height: defaultPadding / 4),
                    // أثناء التحميل 👇
                    // const BannerSSkelton(),
                    BannerSStyle5(
                      title: "الجمعة السوداء",
                      subtitle: "خصم 50%",
                      bottomText: "تشكيلة".toUpperCase(),
                      press: () {
                        Navigator.pushNamed(context, onSaleScreenRoute);
                      },
                    ),
                    const SizedBox(height: defaultPadding / 4),
                  ],
                ),
              ),
               const SliverToBoxAdapter(child: BestSellers()),
            ],
          ),
        ),
      ),
    );
  }
}
