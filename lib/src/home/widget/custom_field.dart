import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_icons.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/svg_holder.dart';
import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  const CustomField({super.key, this.title, this.hint = "", this.icon});
  final String? title;
  final String hint;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0),
          child: Text(title ?? "Title", style: AppStyles.sans12White),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.radius,
            color: AppColors.bg2,
            border: Border.all(color: AppColors.stroke, width: 1),
          ),
          height: 38,
          width: 288,
          child: TextField(
            cursorHeight: 16,
            cursorColor: AppColors.white1,
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              hint: Row(
                spacing: 10,
                children: [
                  Text(hint),
                  SvgHolder(iconPath: AppIcons.search),
                ],
              ),
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
          ),
        ),
      ],
    );
  }
}
