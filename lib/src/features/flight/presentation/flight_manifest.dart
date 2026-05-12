import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';
import 'package:air_cargo_front/src/features/flight/presentation/cubit/flight_cubit.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/action_button.dart';
import 'package:air_cargo_front/src/utils/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class FlightManifest extends StatelessWidget {
  const FlightManifest({super.key, required this.flight});

  final FlightItem flight;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 24,
        children: [
          // Back + title
          Row(
            children: [
              ActionButton(
                label: 'Back to List',
                icon: Icons.arrow_forward,
                onTap: () => context.read<FlightCubit>().selectFlight(null),
              ),
            ],
          ),
          Text('Flight Manifest', style: AppStyles.sectionTtl),
          // Flight header card
          _FlightHeader(flight: flight),
          // Manifest table
          _ManifestTable(flight: flight),
          // Summary footer
          _SummaryFooter(flight: flight),
        ],
      ),
    );
  }
}

class _FlightHeader extends StatelessWidget {
  const _FlightHeader({required this.flight});
  final FlightItem flight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.greenBg.withValues(alpha: 0.5), width: 2),
      ),
      child: Row(
        spacing: 24,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.greenBg.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.flight, color: AppColors.greenBg, size: 24),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 10,
                children: [
                  Text(flight.flightNumber,
                      style: AppStyles.sectionTtl.copyWith(fontSize: 22)),
                  const StatusBadge(label: 'Active Manifest', color: AppColors.greenBg),
                ],
              ),
              Text(DateFormat('dd.MM.yyyy').format(flight.date),
                  style: AppStyles.sans12White),
            ],
          ),
          const VerticalDivider(width: 1, color: AppColors.stroke),
          _HeaderField(
            label: 'DESTINATION ROUTE',
            value: '${flight.fromCode} - ${flight.toCode}',
            icon: Icons.location_on_outlined,
          ),
          _HeaderField(
            label: 'ASSIGNED WORKER',
            value: flight.workerName,
            icon: Icons.person_outline,
          ),
          _HeaderField(
            label: 'MANIFEST STATUS',
            value: 'Verified',
            icon: Icons.verified_outlined,
            valueColor: AppColors.greenBg,
          ),
        ],
      ),
    );
  }
}

class _HeaderField extends StatelessWidget {
  const _HeaderField({
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(label, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
        Row(
          spacing: 6,
          children: [
            Icon(icon, size: 14, color: valueColor ?? AppColors.white2),
            Text(value,
                style: AppStyles.sans14w.copyWith(
                  color: valueColor ?? AppColors.white1,
                  fontWeight: FontWeight.w600,
                )),
          ],
        ),
      ],
    );
  }
}

class _ManifestTable extends StatelessWidget {
  const _ManifestTable({required this.flight});
  final FlightItem flight;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Text('Assigned Cargo Manifest',
                    style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700, color: AppColors.white1)),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.stroke),
          _ManifestHeader(),
          const Divider(height: 1, color: AppColors.stroke),
          if (flight.manifest.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Center(child: Text('No cargo assigned', style: AppStyles.sans14w)),
            )
          else
            ...flight.manifest.map((item) => _ManifestRow(item: item)),
        ],
      ),
    );
  }
}

class _ManifestHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const cols = ['Tracking Number', 'Photos', 'Weight (kg)', 'Price (USD)', 'Status'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: cols.map((c) {
          final isFirst = c == cols.first;
          return Expanded(
            flex: isFirst ? 2 : 1,
            child: Text(c, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
          );
        }).toList(),
      ),
    );
  }
}

class _ManifestRow extends StatelessWidget {
  const _ManifestRow({required this.item});
  final ManifestItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.stroke, width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Row(
              spacing: 8,
              children: [
                const Icon(Icons.description_outlined, size: 14, color: AppColors.stroke),
                Text(item.trackingNumber,
                    style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Expanded(
            child: Row(
              spacing: 4,
              children: [
                _PhotoSlot(),
                _PhotoSlot(),
              ],
            ),
          ),
          Expanded(
            child: Text('${item.weight}',
                style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w600)),
          ),
          Expanded(
            child: Text(
              '\$${item.price.toStringAsFixed(2)}',
              style: AppStyles.sans14w.copyWith(
                color: AppColors.greenBg,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(child: _statusIcon(item)),
        ],
      ),
    );
  }

  Widget _statusIcon(ManifestItem item) {
    if (item.hasException) {
      return const Icon(Icons.error_outline, color: AppColors.red, size: 20);
    }
    if (item.isPaid) {
      return const Icon(Icons.check_circle_outline, color: AppColors.greenBg, size: 20);
    }
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.stroke, width: 1.5),
      ),
    );
  }
}

class _PhotoSlot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.bg3,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.stroke),
      ),
      child: const Icon(Icons.image_outlined, size: 14, color: AppColors.stroke),
    );
  }
}

class _SummaryFooter extends StatelessWidget {
  const _SummaryFooter({required this.flight});
  final FlightItem flight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.mainGreen,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.greenBg.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          _SummaryItem(
            label: 'TOTAL AMOUNT',
            value: '\$${flight.totalAmount.toStringAsFixed(1)}',
          ),
          _Divider(),
          _SummaryItem(
            label: 'PAID SUM',
            value: '\$${flight.paidAmount.toStringAsFixed(0)}',
            icon: Icons.check_circle_outline,
            iconColor: AppColors.greenBg,
          ),
          _Divider(),
          _SummaryItem(
            label: 'UNPAID SUM',
            value: '\$${flight.unpaidAmount.toStringAsFixed(1)}',
            icon: Icons.error_outline,
            iconColor: AppColors.red,
            valueColor: AppColors.red,
          ),
          _Divider(),
          _SummaryItem(
            label: 'TOTAL WEIGHT',
            value: '${flight.totalWeight} kg',
          ),
          _Divider(),
          _SummaryItem(
            label: 'TOTAL CARGO',
            value: '${flight.manifest.length} units',
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.valueColor,
  });

  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Row(
            spacing: 4,
            children: [
              if (icon != null) Icon(icon, size: 12, color: iconColor),
              Text(label, style: AppStyles.tableTitle.copyWith(color: AppColors.white2)),
            ],
          ),
          Text(
            value,
            style: AppStyles.sectionTtl.copyWith(
              fontSize: 20,
              color: valueColor ?? AppColors.white1,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 1,
      color: AppColors.greenBg.withValues(alpha: 0.3),
      margin: const EdgeInsets.symmetric(horizontal: 16),
    );
  }
}
