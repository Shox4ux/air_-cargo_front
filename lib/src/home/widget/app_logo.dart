import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_icons.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/svg_holder.dart';
import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Container(
          height: 32,
          width: 32,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: AppColors.greenBg,
            borderRadius: BorderRadius.circular(6),
          ),
          child: SvgHolder(
            iconPath: AppIcons.cargo,
            size: 32,
            color: AppColors.bg1,
          ),
        ),
        Text("Marakand Cargo", style: AppStyles.appTtl),
      ],
    );
  }
}
