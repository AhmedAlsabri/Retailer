import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductListTile extends StatelessWidget {
  const ProductListTile({
    super.key,
    required this.svgSrc,
    required this.title,
    this.isShowBottomBorder = false,
    required this.press,
  });

  final String svgSrc, title;
  final bool isShowBottomBorder;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return SliverToBoxAdapter(
      child: Column(
        children: [
          const Divider(height: 1),
          ListTile(
            onTap: press,
            minLeadingWidth: 24,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            leading: isRTL
                ? null
                : SvgPicture.asset(
                    svgSrc,
                    height: 24,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
            trailing: isRTL
                ? SvgPicture.asset(
                    svgSrc,
                    height: 24,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  )
                : SvgPicture.asset(
                    "assets/icons/miniRight.svg",
                    color: Theme.of(context).textTheme.bodyMedium!.color,
                  ),
            title: Text(
              title,
              textAlign: isRTL ? TextAlign.right : TextAlign.left,
            ),
          ),
          if (isShowBottomBorder) const Divider(height: 1),
        ],
      ),
    );
  }
}
