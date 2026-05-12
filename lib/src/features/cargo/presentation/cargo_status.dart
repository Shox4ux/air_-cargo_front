import 'package:air_cargo_front/src/features/cargo/data/model/cargo_item.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/cubit/cargo_cubit.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/widgets/cargo_expanded_panel.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/widgets/cargo_table_header.dart';
import 'package:air_cargo_front/src/features/cargo/presentation/widgets/cargo_table_row.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CargoStatus extends StatefulWidget {
  const CargoStatus({super.key});

  @override
  State<CargoStatus> createState() => _CargoStatusState();
}

class _CargoStatusState extends State<CargoStatus> {
  @override
  void initState() {
    super.initState();
    context.read<CargoCubit>().loadCargos();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CargoCubit, CargoState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              SectionHeader(
                title: 'Cargo Status Management',
                subtitle:
                    'Monitor real-time lifecycle tracking of all shipments across logistics hubs.',
              ),
              _FilterBar(),
              if (state.status == CargoLoadStatus.loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(color: AppColors.greenBg),
                  ),
                )
              else if (state.status == CargoLoadStatus.error)
                Center(
                  child: Text(state.message ?? 'Error', style: AppStyles.sans14w),
                )
              else
                _CargoTable(cargos: state.cargos),
            ],
          ),
        );
      },
    );
  }
}

class _FilterBar extends StatefulWidget {
  @override
  State<_FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends State<_FilterBar> {
  String? _selectedFlight;
  final List<String> _flights = ['GJ0678', 'GJ0655', 'GJ0922'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: AppRadius.radius,
        color: AppColors.bg1,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              spacing: 24,
              children: [
                _LabeledField(
                  label: 'Current Flight',
                  child: _DropField(
                    hint: 'All Scheduled Flights',
                    items: _flights,
                    value: _selectedFlight,
                    onChanged: (v) => setState(() => _selectedFlight = v),
                  ),
                ),
                _LabeledField(
                  label: 'Region Toggle',
                  child: Row(
                    spacing: 8,
                    children: [
                      _RegionChip(label: 'Xian (XIY)', isSelected: true),
                      _RegionChip(label: 'Samarkand (SKD)', isSelected: false),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 260,
            child: TextField(
              style: AppStyles.sans14w,
              decoration: InputDecoration(
                hintText: 'Search by Cargo ID (e.g. ATR-...)',
                hintStyle: AppStyles.sans12White,
                prefixIcon: const Icon(Icons.search, color: AppColors.stroke, size: 18),
                filled: true,
                fillColor: AppColors.bg2,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: AppRadius.radius,
                  borderSide: const BorderSide(color: AppColors.stroke),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radius,
                  borderSide: const BorderSide(color: AppColors.stroke),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppRadius.radius,
                  borderSide: const BorderSide(color: AppColors.greenBg),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(label, style: AppStyles.sans12White),
        child,
      ],
    );
  }
}

class _DropField extends StatelessWidget {
  const _DropField({
    required this.hint,
    required this.items,
    this.value,
    this.onChanged,
  });
  final String hint;
  final List<String> items;
  final String? value;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(hint, style: AppStyles.sans12White),
          dropdownColor: AppColors.bg2,
          style: AppStyles.sans14w,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.white2, size: 18),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _RegionChip extends StatelessWidget {
  const _RegionChip({required this.label, required this.isSelected});
  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.greenBg.withValues(alpha: 0.2) : AppColors.bg2,
        borderRadius: AppRadius.radius,
        border: Border.all(
          color: isSelected ? AppColors.greenBg : AppColors.stroke,
        ),
      ),
      child: Row(
        spacing: 6,
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 14,
            color: isSelected ? AppColors.greenBg : AppColors.white2,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontFamily: 'Open Sans',
              fontWeight: FontWeight.w600,
              color: isSelected ? AppColors.greenBg : AppColors.white2,
            ),
          ),
        ],
      ),
    );
  }
}

class _CargoTable extends StatelessWidget {
  const _CargoTable({required this.cargos});
  final List<CargoItem> cargos;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
        color: AppColors.bg1,
      ),
      child: Column(
        children: [
          const CargoTableHeader(),
          const Divider(height: 1, color: AppColors.stroke),
          ...cargos.map((cargo) => _CargoRowWithExpansion(cargo: cargo)),
          _TableFooter(count: cargos.length, exceptions: cargos
              .where((c) => c.inChina?.hasException == true || c.tillWarehouse?.hasException == true)
              .length),
        ],
      ),
    );
  }
}

class _CargoRowWithExpansion extends StatelessWidget {
  const _CargoRowWithExpansion({required this.cargo});
  final CargoItem cargo;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CargoCubit, CargoState>(
      buildWhen: (prev, curr) => prev.expandedId != curr.expandedId,
      builder: (context, state) {
        final isExpanded = state.expandedId == cargo.id;
        return Column(
          children: [
            CargoTableRow(
              cargo: cargo,
              isExpanded: isExpanded,
              onToggle: () => context.read<CargoCubit>().toggleExpanded(cargo.id),
            ),
            if (isExpanded) ...[
              const Divider(height: 1, color: AppColors.stroke),
              CargoExpandedPanel(cargo: cargo),
            ],
            const Divider(height: 1, color: AppColors.stroke),
          ],
        );
      },
    );
  }
}

class _TableFooter extends StatelessWidget {
  const _TableFooter({required this.count, required this.exceptions});
  final int count;
  final int exceptions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TOTAL DISPLAYED', style: AppStyles.tableTitle),
              Text(
                '$count Cargo Units',
                style: AppStyles.sans14w.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white1,
                ),
              ),
            ],
          ),
          const SizedBox(width: 32),
          if (exceptions > 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ISSUES FOUND', style: AppStyles.tableTitle),
                Text(
                  '$exceptions Exception${exceptions > 1 ? 's' : ''}',
                  style: AppStyles.sans14w.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.red,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
