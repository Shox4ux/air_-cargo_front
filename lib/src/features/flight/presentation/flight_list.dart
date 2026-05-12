import 'package:air_cargo_front/src/features/flight/data/model/flight_item.dart';
import 'package:air_cargo_front/src/features/flight/presentation/cubit/flight_cubit.dart';
import 'package:air_cargo_front/src/features/flight/presentation/flight_manifest.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/action_button.dart';
import 'package:air_cargo_front/src/utils/widgets/section_header.dart';
import 'package:air_cargo_front/src/utils/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class FlightList extends StatefulWidget {
  const FlightList({super.key});

  @override
  State<FlightList> createState() => _FlightListState();
}

class _FlightListState extends State<FlightList> {
  @override
  void initState() {
    super.initState();
    context.read<FlightCubit>().loadFlights();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FlightCubit, FlightState>(
      builder: (context, state) {
        if (state.selectedFlight != null) {
          return FlightManifest(flight: state.selectedFlight!);
        }
        return _FlightListView(state: state);
      },
    );
  }
}

class _FlightListView extends StatelessWidget {
  const _FlightListView({required this.state});
  final FlightState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FlightCubit>();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 24,
        children: [
          SectionHeader(
            title: 'Flight Logistics',
            subtitle: 'Manage and monitor all scheduled flight routes and cargo assignments.',
            actions: [
              ActionButton(label: 'Export Manifest', icon: Icons.download_outlined, onTap: () {}),
              ActionButton(label: '+ Schedule Flight', isPrimary: true, onTap: () {}),
            ],
          ),
          _FilterBar(),
          Container(
            decoration: BoxDecoration(
              color: AppColors.bg1,
              borderRadius: AppRadius.radius,
              border: Border.all(color: AppColors.stroke),
            ),
            child: Column(
              children: [
                _TabBar(selected: state.selectedTab, onSelect: cubit.selectTab),
                const Divider(height: 1, color: AppColors.stroke),
                if (state.status == FlightLoadStatus.loading)
                  const Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(color: AppColors.greenBg),
                  )
                else ...[
                  _FlightTableHeader(),
                  const Divider(height: 1, color: AppColors.stroke),
                  ...state.filtered.map((f) => _FlightRow(
                        flight: f,
                        onTap: () => cubit.selectFlight(f),
                      )),
                  _TableFooter(total: state.filtered.length),
                ],
              ],
            ),
          ),
          _SummaryCards(flights: state.flights),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Row(
        spacing: 16,
        children: [
          _DateField(label: 'FROM DATE', value: '01.05.2024'),
          _DateField(label: 'TO DATE', value: '31.05.2024'),
          _DropFilter(label: 'ROUTE', hint: 'All Routes'),
          _SearchFilter(label: 'FLIGHT NUMBER', hint: 'Search GJ0000...'),
          const Icon(Icons.tune, color: AppColors.stroke),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(label, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.bg2,
            borderRadius: AppRadius.radius,
            border: Border.all(color: AppColors.stroke),
          ),
          child: Row(
            spacing: 8,
            children: [
              const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.stroke),
              Text(value, style: AppStyles.sans14w),
            ],
          ),
        ),
      ],
    );
  }
}

class _DropFilter extends StatelessWidget {
  const _DropFilter({required this.label, required this.hint});
  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(label, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
        Container(
          width: 160,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.bg2,
            borderRadius: AppRadius.radius,
            border: Border.all(color: AppColors.stroke),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(hint, style: AppStyles.sans14w),
              const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.white2),
            ],
          ),
        ),
      ],
    );
  }
}

class _SearchFilter extends StatelessWidget {
  const _SearchFilter({required this.label, required this.hint});
  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text(label, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
        SizedBox(
          width: 200,
          child: TextField(
            style: AppStyles.sans14w,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppStyles.sans12White,
              prefixIcon: const Icon(Icons.search, color: AppColors.stroke, size: 16),
              filled: true,
              fillColor: AppColors.bg2,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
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
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({required this.selected, required this.onSelect});
  final FlightTab selected;
  final ValueChanged<FlightTab> onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          _Tab(label: 'Active Flights', tab: FlightTab.active, selected: selected, onSelect: onSelect),
          _Tab(label: 'Completed', tab: FlightTab.completed, selected: selected, onSelect: onSelect),
          _Tab(label: 'Cancelled', tab: FlightTab.cancelled, selected: selected, onSelect: onSelect),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.label, required this.tab, required this.selected, required this.onSelect});
  final String label;
  final FlightTab tab;
  final FlightTab selected;
  final ValueChanged<FlightTab> onSelect;

  @override
  Widget build(BuildContext context) {
    final isSelected = tab == selected;
    return InkWell(
      onTap: () => onSelect(tab),
      borderRadius: AppRadius.radius,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.greenBg.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: AppRadius.radius,
          border: Border.all(
            color: isSelected ? AppColors.greenBg : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: AppStyles.sans14w.copyWith(
            color: isSelected ? AppColors.greenBg : AppColors.white2,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

class _FlightTableHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const cols = ['Date', 'Destination / Route', 'Assigned Worker', 'Flight Number', 'Status', 'Actions'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: cols.map((c) => Expanded(
          child: Text(c, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
        )).toList(),
      ),
    );
  }
}

class _FlightRow extends StatelessWidget {
  const _FlightRow({required this.flight, required this.onTap});
  final FlightItem flight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.stroke, width: 0.5)),
        ),
        child: Row(
          children: [
            // Date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(DateFormat('dd.MM.yyyy').format(flight.date),
                      style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w600)),
                  Text('SCHEDULED TIME', style: AppStyles.sans12White.copyWith(fontSize: 10, color: AppColors.stroke)),
                ],
              ),
            ),
            // Route
            Expanded(
              child: RouteDisplay(codes: [flight.fromCode, flight.toCode]),
            ),
            // Worker
            Expanded(
              child: Row(
                spacing: 8,
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.bg3,
                    child: Text(flight.workerName.substring(0, 1),
                        style: AppStyles.sans12White.copyWith(fontSize: 11)),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(flight.workerName,
                            style: AppStyles.sans12White.copyWith(color: AppColors.white1),
                            overflow: TextOverflow.ellipsis),
                        Text(flight.workerRole,
                            style: AppStyles.sans12White.copyWith(fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Flight number
            Expanded(
              child: Row(
                spacing: 6,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.greenBg.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.flight, size: 14, color: AppColors.greenBg),
                  ),
                  Text(flight.flightNumber,
                      style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            // Status
            Expanded(child: _flightStatusBadge(flight.status)),
            // Actions
            Expanded(
              child: Row(
                spacing: 8,
                children: [
                  ActionButton(label: 'View', onTap: onTap),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _flightStatusBadge(FlightStatus status) {
    switch (status) {
      case FlightStatus.scheduled:
        return const StatusBadge(label: 'Scheduled', color: AppColors.white2);
      case FlightStatus.delayed:
        return StatusBadge(label: 'Delayed', color: Colors.orange.shade400);
      case FlightStatus.inAir:
        return const StatusBadge(label: 'In Air', color: AppColors.greenBg);
      case FlightStatus.arrived:
      case FlightStatus.completed:
        return const StatusBadge(label: 'Arrived', color: AppColors.greenBg);
      case FlightStatus.boarding:
        return StatusBadge(label: 'Boarding', color: Colors.teal.shade300);
      case FlightStatus.cancelled:
        return const StatusBadge(label: 'Cancelled', color: AppColors.red);
    }
  }
}

class _TableFooter extends StatelessWidget {
  const _TableFooter({required this.total});
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Page 1 of ${(total / 6).ceil()}', style: AppStyles.sans12White),
          Row(
            spacing: 8,
            children: [
              ActionButton(label: 'Previous', onTap: () {}),
              ActionButton(label: 'Next', onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryCards extends StatelessWidget {
  const _SummaryCards({required this.flights});
  final List<FlightItem> flights;

  @override
  Widget build(BuildContext context) {
    final totalTonnage = flights.fold<double>(0, (s, f) => s + f.totalWeight) / 1000;
    return Row(
      spacing: 16,
      children: [
        _SummaryCard(icon: Icons.flight, label: 'TOTAL FLIGHTS TODAY',
            value: '${flights.length} Flights'),
        _SummaryCard(icon: Icons.arrow_forward, label: 'TOTAL TONNAGE',
            value: '${totalTonnage.toStringAsFixed(1)} Tons', iconBg: Colors.orange.shade700),
        _SummaryCard(icon: Icons.search, label: 'AVERAGE CAPACITY',
            value: '88.4%', iconBg: AppColors.greenBg),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.value,
    this.iconBg,
  });
  final IconData icon;
  final String label;
  final String value;
  final Color? iconBg;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.bg1,
          borderRadius: AppRadius.radius,
          border: Border.all(color: AppColors.stroke),
        ),
        child: Row(
          spacing: 14,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: (iconBg ?? AppColors.bg3).withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconBg ?? AppColors.white2, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
                Text(value, style: AppStyles.sectionTtl.copyWith(fontSize: 22)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
