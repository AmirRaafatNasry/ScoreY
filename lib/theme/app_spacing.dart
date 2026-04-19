import 'package:flutter/widgets.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;

  static const EdgeInsets cardMargin = EdgeInsets.symmetric(
    horizontal: md,
    vertical: 6,
  );
  static const EdgeInsets cardContent = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: 14,
  );
  static const double sectionGap = lg;
  static const EdgeInsets listVertical = EdgeInsets.only(top: lg, bottom: xl);
  static const EdgeInsets dialogContent = EdgeInsets.all(20);
}
