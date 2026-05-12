import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:flutter/material.dart';

class BorderedContainer extends StatelessWidget {
  const BorderedContainer({
    super.key,
    required this.child,
    this.padding,
    this.color = AppColors.bg1,
    this.height,
    this.width = double.infinity,
    this.borderRadius,
  });
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color color;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? AppRadius.radius,
        color: color,
        border: Border.all(color: AppColors.stroke, width: 1),
      ),
      child: child,
    );
  }
}
