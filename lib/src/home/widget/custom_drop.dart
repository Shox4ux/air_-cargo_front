import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:flutter/material.dart';

class CustomDrop extends StatelessWidget {
  const CustomDrop({
    super.key,
    this.title,
    this.hint = "",
    this.icon,
    required this.data,
    this.onChanged,
    this.value,
  });
  final String? title;
  final String hint;
  final String? icon;
  final List<String> data;
  final void Function(String? val)? onChanged;
  final String? value;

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
          width: 280,
          child: SizedBox(
            width: 280,
            child: DropdownButtonFormField<String>(
              initialValue: value,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.stroke, width: 1),
                ),
              ),
              items: data
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
