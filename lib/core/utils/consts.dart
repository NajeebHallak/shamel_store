import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart'
    show BorderRadius, EdgeInsetsGeometry, Radius;

class Consts {
  static BorderRadius kBorderRadius = AppRadius.kBorderRadiusLarge;
  static Radius kBorderCircularSheet = const Radius.circular(
    16.0,
  ); // Keeps standard for sheets if not using AppRadius
  static EdgeInsetsGeometry kPadding = AppPaddings.screenPadding;
  static double kSizedIcon = 21.rW;
  static double kSizedIconTitle = 30.rW;
  static double kHeightButtonsTitle = 54.rH;
  static double kHeightButtons = 45.rH;
  static String kPasswordKye = 'passwor_key';
  static String kEmailKye = 'email_key';
  static String kNameKye = 'name_key';
  static String kNumberKye = 'number_key';
}
