import 'package:flutter/material.dart';

import 'app_colors.dart';

// DM Sans is bundled in assets/fonts (see pubspec.yaml), so it works offline.
ThemeData buildAppTheme() {
  ThemeData base = ThemeData(
    useMaterial3: true,
    fontFamily: 'DMSans',
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.green),
    scaffoldBackgroundColor: AppColors.background,
  );

  TextTheme textTheme = base.textTheme.apply(
    bodyColor: AppColors.ink,
    displayColor: AppColors.ink,
  );

  return base.copyWith(textTheme: textTheme);
}
