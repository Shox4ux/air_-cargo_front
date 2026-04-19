import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgHolder extends StatelessWidget {
  const SvgHolder({
    super.key,
    required this.iconPath,
    this.size = 24,
    this.color = AppColors.white1,
  });
  final String iconPath;
  final double size;
  final Color color;

  // colorFilter: ColorFilter.mode(
  //   isSelected ? activeColor : inactiveColor,
  //   BlendMode.srcIn,
  // ),

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      iconPath,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
