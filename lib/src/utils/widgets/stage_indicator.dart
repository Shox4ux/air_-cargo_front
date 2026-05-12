import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_icons.dart';
import 'package:air_cargo_front/src/utils/widgets/svg_holder.dart';
import 'package:flutter/material.dart';

class StageIndicator extends StatelessWidget {
  const StageIndicator({
    super.key,
    required this.isCompleted,
    this.hasException = false,
  });

  final bool isCompleted;
  final bool hasException;

  @override
  Widget build(BuildContext context) {
    if (hasException) {
      return Container(
        width: 24,
        height: 24,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.red,
        ),
        child: const Icon(Icons.close, size: 14, color: Colors.white),
      );
    }
    if (isCompleted) {
      return SvgHolder(
        iconPath: AppIcons.checked,
        size: 22,
        color: AppColors.greenBg,
      );
    }
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.stroke, width: 1.5),
      ),
    );
  }
}
