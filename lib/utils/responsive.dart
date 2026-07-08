import 'package:flutter/material.dart';

/// Breakpoints:
/// Mobile  : < 700
/// Tablet  : 700 - 1100
/// Desktop : > 1100
class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 700;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 700 &&
      MediaQuery.of(context).size.width < 1100;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1100) return desktop;
    if (width >= 700) return tablet ?? desktop;
    return mobile;
  }
}

class AppColors {
  static const bg = Color(0xFFF4F5FA);
  static const sidebar = Colors.white;
  static const primary = Color(0xFF6C5CE7);
  static const dark = Color(0xFF241E4E);
  static const cardPurple = Color(0xFF3D2A73);
  static const pink = Color(0xFFFF5D8F);
  static const textGrey = Color(0xFF9B9BAB);
}
