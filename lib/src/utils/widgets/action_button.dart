import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.isPrimary = false,
    this.isDanger = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isPrimary;
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    final bg = isPrimary
        ? AppColors.greenBg
        : isDanger
            ? AppColors.red.withValues(alpha: 0.1)
            : Colors.transparent;
    final fg = isPrimary
        ? Colors.white
        : isDanger
            ? AppColors.red
            : AppColors.white2;
    final border = isPrimary
        ? AppColors.greenBg
        : isDanger
            ? AppColors.red.withValues(alpha: 0.4)
            : AppColors.stroke;

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.radius,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: AppRadius.radius,
          border: Border.all(color: border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            if (icon != null) Icon(icon, size: 16, color: fg),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontFamily: 'Open Sans',
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
