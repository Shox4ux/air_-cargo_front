import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static TextStyle appTtl = TextStyle(
    fontSize: 20,
    color: AppColors.greenBg,
    fontFamily: "Roboto",
    fontWeight: FontWeight.w700,
  );

  static TextStyle sectionTtl = TextStyle(
    fontSize: 30,
    color: AppColors.white1,
    fontFamily: "Roboto",
    fontWeight: FontWeight.w700,
  );
  static TextStyle roboto12Ttl = TextStyle(
    fontSize: 12,
    color: AppColors.white1,
    fontFamily: "Roboto",
    fontWeight: FontWeight.w700,
  );

  static TextStyle mainSubTtl = TextStyle(
    fontSize: 16,
    color: AppColors.white2,
    fontFamily: "Open Sans",
    fontWeight: FontWeight.w400,
  );

  static TextStyle sans14w = TextStyle(
    fontSize: 14,
    color: AppColors.white2,
    fontFamily: "Open Sans",
    fontWeight: FontWeight.w500,
  );

  static TextStyle sans14Green = TextStyle(
    fontSize: 14,
    color: AppColors.iconGreen,
    fontFamily: "Open Sans",
    fontWeight: FontWeight.w700,
  );
  static TextStyle sans12Green = TextStyle(
    fontSize: 12,
    color: AppColors.greenBg,
    fontFamily: "Open Sans",
    fontWeight: FontWeight.w700,
  );

  static TextStyle tableTitle = TextStyle(
    fontSize: 12,
    color: AppColors.white2,
    fontFamily: "Open Sans",
    fontWeight: FontWeight.w700,
  );
  static TextStyle sans12White = TextStyle(
    fontSize: 12,
    color: AppColors.white2,
    fontFamily: "Open Sans",
    fontWeight: FontWeight.w500,
  );
}
