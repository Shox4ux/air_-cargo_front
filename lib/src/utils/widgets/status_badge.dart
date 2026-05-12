import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontFamily: 'Open Sans',
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class RouteChip extends StatelessWidget {
  const RouteChip({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.bg3,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Text(
        code,
        style: const TextStyle(
          fontSize: 12,
          fontFamily: 'Open Sans',
          fontWeight: FontWeight.w700,
          color: AppColors.white1,
        ),
      ),
    );
  }
}

class RouteDisplay extends StatelessWidget {
  const RouteDisplay({super.key, required this.codes});

  final List<String> codes;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (int i = 0; i < codes.length; i++) {
      children.add(RouteChip(code: codes[i]));
      if (i < codes.length - 1) {
        children.add(const Icon(Icons.arrow_forward, size: 12, color: AppColors.white2));
      }
    }
    return Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: children);
  }
}
