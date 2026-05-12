import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/stage_indicator.dart';
import 'package:flutter/material.dart';

class CargoTableRow extends StatelessWidget {
  const CargoTableRow({
    super.key,
    required this.cargo,
    required this.isExpanded,
    required this.onToggle,
  });

  final CargoItem cargo;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        color: isExpanded ? AppColors.mainGreen.withValues(alpha: 0.3) : Colors.transparent,
        child: Row(
          children: [
            // ID / CLIENT
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cargo.trackCode,
                    style: AppStyles.sans14w.copyWith(
                      color: AppColors.greenBg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(cargo.clientName, style: AppStyles.sans12White),
                ],
              ),
            ),
            // TILL WHSE
            Expanded(child: _StageCell(stage: cargo.tillWarehouse)),
            // IN CHINA
            Expanded(child: _StageCell(stage: cargo.inChina)),
            // ON FLIGHT
            Expanded(child: _StageCell(stage: cargo.onFlight)),
            // IN UZB
            Expanded(child: _StageCell(stage: cargo.inUzb)),
            // TILL CLIENT
            Expanded(child: _StageCell(stage: cargo.tillClient)),
            // RECEIVED
            Expanded(child: _StageCell(stage: cargo.received)),
            // Expand toggle
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: AppColors.white2,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StageCell extends StatelessWidget {
  const _StageCell({this.stage});
  final CargoStage? stage;

  @override
  Widget build(BuildContext context) {
    if (stage == null) {
      return Center(
        child: Text('—', style: TextStyle(color: AppColors.stroke, fontSize: 16)),
      );
    }
    return Center(
      child: StageIndicator(
        isCompleted: stage!.isCompleted,
        hasException: stage!.hasException,
      ),
    );
  }
}
