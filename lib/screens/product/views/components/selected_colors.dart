import 'package:flutter/material.dart';

import '../../../../constants.dart';
import 'color_dot.dart';

class SelectedColors extends StatelessWidget {
  const SelectedColors({
    super.key,
    required this.colors,
    required this.selectedColorIndex,
    required this.press,
  });
  final List<Color> colors;
  final int selectedColorIndex;
  final ValueChanged<int> press;

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    final label = isRTL ? 'اختر اللون' : 'Select Color';

    return Column(
      crossAxisAlignment:
          isRTL ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment:
                isRTL ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: List.generate(
              colors.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                    left: index == 0 ? defaultPadding : defaultPadding / 2),
                child: ColorDot(
                  color: colors[index],
                  isActive: selectedColorIndex == index,
                  press: () => press(index),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
