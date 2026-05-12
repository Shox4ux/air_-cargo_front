import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/action_button.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CargoExpandedPanel extends StatelessWidget {
  const CargoExpandedPanel({super.key, required this.cargo});

  final CargoItem cargo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppColors.bg2,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          // Client info + Global controls
          SizedBox(
            width: 220,
            child: Column(
              spacing: 12,
              children: [
                _ClientCard(cargo: cargo),
                _GlobalControls(),
              ],
            ),
          ),
          // Stage cards grid
          Expanded(
            child: Column(
              spacing: 12,
              children: [
                Row(
                  spacing: 12,
                  children: [
                    Expanded(child: _StageCard(title: 'TILL WAREHOUSE', stage: cargo.tillWarehouse, stageType: _StageType.warehouse)),
                    Expanded(child: _StageCard(title: 'IN CHINA HUB', stage: cargo.inChina, stageType: _StageType.china)),
                    Expanded(child: _StageCard(title: 'ON FLIGHT', stage: cargo.onFlight, stageType: _StageType.flight)),
                  ],
                ),
                Row(
                  spacing: 12,
                  children: [
                    Expanded(child: _StageCard(title: 'IN UZBEKISTAN', stage: cargo.inUzb, stageType: _StageType.uzb)),
                    Expanded(child: _StageCard(title: 'TILL CLIENT (TAXI)', stage: cargo.tillClient, stageType: _StageType.taxi)),
                    Expanded(child: _StageCard(title: 'RECEIVED & FEEDBACK', stage: cargo.received, stageType: _StageType.received)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ClientCard extends StatelessWidget {
  const _ClientCard({required this.cargo});
  final CargoItem cargo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Row(
            spacing: 10,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.bg3,
                child: Text(
                  cargo.clientName.substring(0, 1),
                  style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(cargo.clientName,
                        style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700, color: AppColors.white1)),
                    Text(cargo.clientTier, style: AppStyles.sans12Green),
                  ],
                ),
              ),
            ],
          ),
          _InfoRow(icon: Icons.location_on_outlined, text: cargo.clientAddress),
          _InfoRow(icon: Icons.phone_outlined, text: cargo.clientPhone),
          _InfoRow(icon: Icons.scale_outlined, text: '${cargo.totalWeight} KG total weight', isGreen: true),
          ActionButton(label: 'View Full Profile', onTap: () {}),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, this.isGreen = false});
  final IconData icon;
  final String text;
  final bool isGreen;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 14, color: isGreen ? AppColors.greenBg : AppColors.stroke),
        Expanded(
          child: Text(
            text,
            style: AppStyles.sans12White.copyWith(color: isGreen ? AppColors.greenBg : AppColors.white2),
          ),
        ),
      ],
    );
  }
}

class _GlobalControls extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Text('GLOBAL CONTROLS', style: AppStyles.tableTitle),
          ActionButton(
            label: 'Move to Next Stage',
            icon: Icons.swap_horiz,
            onTap: () {},
          ),
          ActionButton(
            label: 'Mark as Exception',
            icon: Icons.error_outline,
            isDanger: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

enum _StageType { warehouse, china, flight, uzb, taxi, received }

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.title,
    required this.stage,
    required this.stageType,
  });

  final String title;
  final CargoStage? stage;
  final _StageType stageType;

  @override
  Widget build(BuildContext context) {
    final isActive = stage?.isCompleted == true;
    final hasException = stage?.hasException == true;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(
          color: hasException ? AppColors.red.withValues(alpha: 0.5) : AppColors.stroke,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            spacing: 6,
            children: [
              Icon(
                isActive ? Icons.check_circle_outline : Icons.radio_button_unchecked,
                size: 16,
                color: isActive ? AppColors.greenBg : AppColors.stroke,
              ),
              Expanded(
                child: Text(
                  title,
                  style: AppStyles.tableTitle.copyWith(
                    color: isActive ? AppColors.white1 : AppColors.stroke,
                  ),
                ),
              ),
            ],
          ),
          // Photo placeholder
          if (stageType != _StageType.received)
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.bg3,
                borderRadius: BorderRadius.circular(6),
              ),
              child: isActive
                  ? Center(child: Icon(Icons.image_outlined, color: AppColors.stroke, size: 20))
                  : Center(child: Icon(Icons.inventory_2_outlined, color: AppColors.stroke, size: 20)),
            ),
          // Stage-specific content
          _stageContent(stage, stageType),
          // Updated at
          if (stage?.updatedAt != null)
            Row(
              spacing: 4,
              children: [
                Icon(Icons.calendar_today_outlined, size: 11, color: AppColors.stroke),
                Text(
                  'Updated: ${DateFormat('yyyy-MM-dd HH:mm').format(stage!.updatedAt!)}',
                  style: AppStyles.sans12White.copyWith(fontSize: 10),
                ),
              ],
            )
          else
            Text('Updated: —', style: AppStyles.sans12White.copyWith(fontSize: 10, color: AppColors.stroke)),
        ],
      ),
    );
  }

  Widget _stageContent(CargoStage? s, _StageType type) {
    if (s == null) return const SizedBox.shrink();

    switch (type) {
      case _StageType.warehouse:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            if (s.trackingCode != null) ...[
              _FieldLabel('TRACKING CODE'),
              _FieldValue(s.trackingCode!),
            ],
            if (s.note != null) ...[
              _FieldLabel('INTERNAL NOTE'),
              Text(s.note!, style: AppStyles.sans12White.copyWith(fontStyle: FontStyle.italic)),
            ],
          ],
        );

      case _StageType.china:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            if (s.calculatedWeight != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _FieldLabel('CALCULATED WEIGHT'),
                  Text('${s.calculatedWeight} KG',
                      style: AppStyles.sans12Green.copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
            if (s.processingNote != null) ...[
              _FieldLabel('PROCESSING NOTE'),
              _FieldValue(s.processingNote!),
            ],
          ],
        );

      case _StageType.flight:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            if (s.manifestCode != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.greenBg.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.greenBg.withValues(alpha: 0.3)),
                ),
                child: Row(
                  spacing: 6,
                  children: [
                    Icon(Icons.flight, size: 12, color: AppColors.greenBg),
                    Text('Manifest Attached: ${s.manifestCode}',
                        style: AppStyles.sans12Green),
                  ],
                ),
              ),
            if (s.note != null)
              Text(s.note!, style: AppStyles.sans12White),
          ],
        );

      case _StageType.uzb:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            if (s.customsBalance != null) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _FieldLabel('CUSTOMS BALANCE'),
                  Text(
                    s.customsBalance == 0 ? 'Cleared' : '\$${s.customsBalance!.toStringAsFixed(2)}',
                    style: AppStyles.sans12White.copyWith(
                      color: s.customsBalance == 0 ? AppColors.greenBg : AppColors.white1,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              if (s.customsBalance! > 0)
                Text('Payment due on delivery', style: AppStyles.sans12White.copyWith(fontSize: 10)),
            ],
            if (s.note != null) _FieldValue(s.note!),
          ],
        );

      case _StageType.taxi:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            if (s.logisticsNote != null)
              Text(s.logisticsNote!, style: AppStyles.sans12White)
            else
              Text('Pending assignment', style: AppStyles.sans12White.copyWith(color: AppColors.stroke)),
          ],
        );

      case _StageType.received:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            if (s.rating != null && s.rating! > 0)
              Row(
                spacing: 2,
                children: List.generate(5, (i) => Icon(
                  i < (s.rating ?? 0) ? Icons.star : Icons.star_border,
                  size: 16,
                  color: Colors.amber,
                )),
              ),
            if (s.feedback != null)
              Text(
                s.feedback!,
                style: AppStyles.sans12White.copyWith(fontStyle: FontStyle.italic),
              ),
            if (s.isCompleted)
              ActionButton(label: 'Archive Shipment', onTap: () {}),
          ],
        );
    }
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppStyles.tableTitle.copyWith(fontSize: 10, color: AppColors.stroke));
}

class _FieldValue extends StatelessWidget {
  const _FieldValue(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(text, style: AppStyles.sans12White);
}
