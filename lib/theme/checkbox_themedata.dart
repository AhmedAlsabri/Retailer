import 'package:flutter/material.dart';

import '../constants.dart';

// Define whiteColor40 in your constants file if not already defined
const Color whiteColor40 = Color(0x66FFFFFF); // 40% opacity white

CheckboxThemeData checkboxThemeData = CheckboxThemeData(
  checkColor: WidgetStateProperty.all(Colors.white),
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(defaultBorderRadious / 2),
    ),
  ),
  side: const BorderSide(color: whiteColor40), // Use the defined color
);
