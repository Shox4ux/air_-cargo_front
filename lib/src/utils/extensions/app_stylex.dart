import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';

extension AppStyleX on TextStyle {
  TextStyle get roboto => copyWith(fontFamily: "Roboto");
  TextStyle get sans => copyWith(fontFamily: "Sans");
  TextStyle get white => copyWith(color: AppColors.white2);
  TextStyle get green => copyWith(color: AppColors.iconGreen);
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);
}
