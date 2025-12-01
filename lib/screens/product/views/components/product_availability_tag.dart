import 'package:flutter/material.dart';
import 'package:retailer/constants.dart'; // تأكد من استيراد constants.dart بشكل صحيح

class ProductAvailabilityTag extends StatelessWidget {
  const ProductAvailabilityTag({
    super.key,
    required this.isAvailable,
  });

  final bool isAvailable;

  get successColor => null;

  get errorColor => null;

  @override
  Widget build(BuildContext context) {
    // كشف اللغة الحالية من اتجاه النص
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: defaultPadding,
        vertical: defaultPadding / 4,
      ),
      decoration: BoxDecoration(
        color: isAvailable
            ? successColor
            : errorColor, // استخدم successColor و errorColor مباشرة
        borderRadius: const BorderRadius.all(
          Radius.circular(defaultBorderRadious / 2),
        ),
      ),
      child: Text(
        isArabic
            ? (isAvailable ? "متوفر في المخزون" : "غير متوفر حالياً")
            : (isAvailable ? "Available in stock" : "Currently unavailable"),
        style: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
