import 'package:flutter/material.dart';
import 'dart:ui' as ui;

/// Centralized Responsive & Screen Utility Class
/// Initialize this class at the top of your initial screen/build method using:
/// `AppResponsive.init(context);` or with custom figma dimensions:
/// `AppResponsive.init(context, baseWidth: 390, baseHeight: 844);`
class AppResponsive {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double defaultSize;
  static late Orientation orientation;

  // Dynamic Figma Design Dimensions
  static late double _designWidth;
  static late double _designHeight;

  // Screen Breakpoints
  static const double mobileBreakPoint = 600;
  static const double tabletBreakPoint = 1100;

  /// Initialize MediaQuery metrics & base figma size
  static void init(
    BuildContext context, {
    double baseWidth = 375.0,
    double baseHeight = 812.0,
  }) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    orientation = _mediaQueryData.orientation;

    _designWidth = baseWidth;
    _designHeight = baseHeight;
  }

  /// Initialize using dart:ui before context is available (e.g., in main)
  static void initWithoutContext({
    double baseWidth = 375.0,
    double baseHeight = 812.0,
  }) {
    var view = ui.PlatformDispatcher.instance.implicitView;
    if (view != null) {
      screenWidth = view.physicalSize.width / view.devicePixelRatio;
      screenHeight = view.physicalSize.height / view.devicePixelRatio;
      orientation = screenWidth > screenHeight
          ? Orientation.landscape
          : Orientation.portrait;
    } else {
      screenWidth = baseWidth;
      screenHeight = baseHeight;
      orientation = Orientation.portrait;
    }
    _designWidth = baseWidth;
    _designHeight = baseHeight;
  }

  // Device Type Checkers
  static bool get isMobile => screenWidth < mobileBreakPoint;
  static bool get isTablet =>
      screenWidth >= mobileBreakPoint && screenWidth < tabletBreakPoint;
  static bool get isDesktop => screenWidth >= tabletBreakPoint;

  // Responsive Dimensions (Percentages)
  /// Relative Height (e.g., 20.h = 20% of screen height)
  static double h(double percentage) => screenHeight * (percentage / 100);

  /// Relative Width (e.g., 50.w = 50% of screen width)
  static double w(double percentage) => screenWidth * (percentage / 100);

  /// Dynamic Spacing based on dynamic figma design width & height
  static double setWidth(double size) => (size / _designWidth) * screenWidth;
  static double setHeight(double size) => (size / _designHeight) * screenHeight;
  static double setSp(double size) => (size / _designWidth) * screenWidth;
}

/// Dynamic Padding & Margins Constants (Supports RTL / Multi-Language)
class AppPaddings {
  // Static Design Tokens
  static const double p4 = 4.0;
  static const double p8 = 8.0;
  static const double p12 = 12.0;
  static const double p16 = 16.0;
  static const double p20 = 20.0;
  static const double p24 = 24.0;
  static const double p32 = 32.0;

  // Responsive Edge Insets
  static EdgeInsets get screenPadding => EdgeInsets.symmetric(
    horizontal: AppResponsive.isMobile ? 16.0 : 32.0,
    vertical: AppResponsive.isMobile ? 12.0 : 24.0,
  );

  static EdgeInsets get horizontalSymmetric =>
      EdgeInsets.symmetric(horizontal: AppResponsive.isMobile ? 16.0 : 24.0);

  static EdgeInsets get verticalSymmetric =>
      EdgeInsets.symmetric(vertical: AppResponsive.isMobile ? 12.0 : 20.0);

  static EdgeInsets all(double value) =>
      EdgeInsets.all(AppResponsive.setWidth(value));

  /// Directional padding (Adapts automatically to Arabic/English)
  static EdgeInsetsDirectional only({
    double start = 0,
    double top = 0,
    double end = 0,
    double bottom = 0,
  }) => EdgeInsetsDirectional.only(
    start: AppResponsive.setWidth(start),
    top: AppResponsive.setHeight(top),
    end: AppResponsive.setWidth(end),
    bottom: AppResponsive.setHeight(bottom),
  );
}

/// Dynamic Gap & Spacing Constants for Column/Row
class AppGap {
  static Widget get h4 => SizedBox(height: AppResponsive.setHeight(4));
  static Widget get h8 => SizedBox(height: AppResponsive.setHeight(8));
  static Widget get h10 => SizedBox(height: AppResponsive.setHeight(10));
  static Widget get h12 => SizedBox(height: AppResponsive.setHeight(12));
  static Widget get h15 => SizedBox(height: AppResponsive.setHeight(15));
  static Widget get h16 => SizedBox(height: AppResponsive.setHeight(16));
  static Widget get h20 => SizedBox(height: AppResponsive.setHeight(20));
  static Widget get h24 => SizedBox(height: AppResponsive.setHeight(24));
  static Widget get h30 => SizedBox(height: AppResponsive.setHeight(30));
  static Widget get h32 => SizedBox(height: AppResponsive.setHeight(32));
  static Widget get h35 => SizedBox(height: AppResponsive.setHeight(35));
  static Widget get h50 => SizedBox(height: AppResponsive.setHeight(50));

  static Widget get w4 => SizedBox(width: AppResponsive.setWidth(4));
  static Widget get w8 => SizedBox(width: AppResponsive.setWidth(8));
  static Widget get w10 => SizedBox(width: AppResponsive.setWidth(10));
  static Widget get w12 => SizedBox(width: AppResponsive.setWidth(12));
  static Widget get w16 => SizedBox(width: AppResponsive.setWidth(16));
  static Widget get w20 => SizedBox(width: AppResponsive.setWidth(20));
  static Widget get w24 => SizedBox(width: AppResponsive.setWidth(24));
}

/// Border Radius Constants
class AppRadius {
  static const double r4 = 4.0;
  static const double r8 = 8.0;
  static const double r12 = 12.0;
  static const double r16 = 16.0;
  static const double r20 = 20.0;
  static const double r24 = 24.0;
  static const double r32 = 32.0;

  static BorderRadius get kBorderRadiusSmall => BorderRadius.circular(r8);
  static BorderRadius get kBorderRadiusMedium => BorderRadius.circular(r12);
  static BorderRadius get kBorderRadiusLarge => BorderRadius.circular(r16);
  static BorderRadius get kBorderRadiusXLarge => BorderRadius.circular(r24);
  static BorderRadius get kBorderRadiusCircular => BorderRadius.circular(100);
}

/// Responsive Font Sizes
class AppFontSize {
  static double get caption => AppResponsive.setSp(10);
  static double get bodySmall => AppResponsive.setSp(12);
  static double get bodyMedium => AppResponsive.setSp(14);
  static double get bodyLarge => AppResponsive.setSp(16);
  static double get titleSmall => AppResponsive.setSp(18);
  static double get titleMedium => AppResponsive.setSp(20);
  static double get titleLarge => AppResponsive.setSp(24);
  static double get heading => AppResponsive.setSp(28);
  static double get display => AppResponsive.setSp(34);
}

/// Extensions for cleaner & faster syntax
extension ResponsiveNumExtension on num {
  /// Responsive Width (e.g. 16.rW)
  double get rW => AppResponsive.setWidth(toDouble());

  /// Responsive Height (e.g. 24.rH)
  double get rH => AppResponsive.setHeight(toDouble());

  /// Responsive Font Size (e.g. 14.rSp)
  double get rSp => AppResponsive.setSp(toDouble());
}
