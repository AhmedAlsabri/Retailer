import 'package:flutter/material.dart';
import 'package:retailer/components/network_image_with_loader.dart';

import '../../../../constants.dart';

class ProductImages extends StatelessWidget {
  const ProductImages({
    super.key,
    required this.images,
  });

  final String images;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: AspectRatio(
        aspectRatio: 1,
        child: Padding(
          padding: const EdgeInsets.only(right: defaultPadding),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(defaultBorderRadious * 2),
            child: NetworkImageWithLoader(
              images.isNotEmpty
                  ? images // عرض أول صورة فقط من القائمة
                  : 'https://via.placeholder.com/150', // صورة بديلة في حال القائمة فارغة
            ),
          ),
        ),
      ),
    );
  }
}
