import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:flutter/material.dart';

class CargoTableHeader extends StatelessWidget {
  const CargoTableHeader({super.key});

  static const List<String> _columns = [
    'ID / CLIENT',
    'TILL WHSE',
    'IN CHINA',
    'ON FLIGHT',
    'IN UZB',
    'TILL CLIENT',
    'RECEIVED',
    '',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: _columns.map((col) {
          final isFirst = col == _columns.first;
          final isLast = col == _columns.last;
          return Expanded(
            flex: isFirst ? 3 : 1,
            child: Text(
              col,
              textAlign: isLast ? TextAlign.right : TextAlign.center,
              style: AppStyles.tableTitle.copyWith(color: AppColors.stroke),
            ),
          );
        }).toList(),
      ),
    );
  }
}
