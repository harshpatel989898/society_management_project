import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  // Wing letter inside circle/avatar
  static const TextStyle wingLetter = TextStyle(
    fontSize: 22, // changed from 24 → 22
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  // Wing name next to the circle/avatar
  static const TextStyle wingName = TextStyle(
    fontSize: 18, // changed from 20 → 18
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  // Small text for secondary info or description
  static const TextStyle smallText = TextStyle(
    fontSize: 14, // added for smaller labels
    fontWeight: FontWeight.normal,
    color: AppColors.white,
  );
}
