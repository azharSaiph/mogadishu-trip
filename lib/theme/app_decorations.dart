import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppDecorations {
  AppDecorations._();

  /// White rounded card with a hairline border and a soft shadow.
  static BoxDecoration card({double radius = 22, Color color = AppColors.surface}) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(color: AppColors.shadow, blurRadius: 18, offset: Offset(0, 6)),
      ],
    );
  }
}
