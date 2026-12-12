import 'package:flutter/widgets.dart';

/// Layout scale used across the app. Every gap in the UI comes from here.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const EdgeInsets screen = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets card = EdgeInsets.all(md);
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 999;
}

abstract final class AppSizes {
  static const double leadingIcon = 40;
  static const double unreadBar = 4;
  static const double badgeDot = 8;
  static const double maxContentWidth = 560;
}
