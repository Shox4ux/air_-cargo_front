import 'package:air_cargo_front/src/features/destinations/data/model/destination_model.dart';
import 'package:air_cargo_front/src/features/destinations/presentation/cubit/destination_cubit.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/action_button.dart';
import 'package:air_cargo_front/src/utils/widgets/section_header.dart';
import 'package:air_cargo_front/src/utils/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DestinationList extends StatefulWidget {
  const DestinationList({super.key});

  @override
  State<DestinationList> createState() => _DestinationListState();
}

class _DestinationListState extends State<DestinationList> {
  @override
  void initState() {
    super.initState();
    context.read<DestinationCubit>().loadDestinations();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DestinationCubit, DestinationState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              SectionHeader(
                title: 'Destinations & Routes',
                subtitle: 'Manage global logistics hubs and monitor active flight corridors.',
                actions: [
                  ActionButton(label: 'Filter Hubs', icon: Icons.tune, onTap: () {}),
                  ActionButton(label: '+ Add New Destination', isPrimary: true, onTap: () {}),
                ],
              ),
              _StatsRow(),
              _SearchBar(),
              if (state.status == DestinationStatus.loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(color: AppColors.greenBg),
                  ),
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16,
                  children: [
                    Expanded(flex: 3, child: _LanesGrid(destinations: state.destinations)),
                    SizedBox(width: 280, child: _QuickOverview(destinations: state.destinations)),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stats = [
      _StatItem(icon: Icons.location_on_outlined, label: 'Active Routes', value: '24', sub: '6 international, 18 regional'),
      _StatItem(icon: Icons.anchor, label: 'Primary Hub', value: 'XIY', sub: 'Xian Xianyang International'),
      _StatItem(icon: Icons.trending_up, label: 'Daily Throughput', value: '428.5t', sub: 'Avg. cargo weight per day'),
      _StatItem(icon: Icons.access_time, label: 'Next Flight In', value: '14m 20s', sub: 'Flight Gj0678 (Xian Hub)'),
    ];
    return Row(
      spacing: 16,
      children: stats.map((s) => Expanded(child: _StatCard(stat: s))).toList(),
    );
  }
}

class _StatItem {
  const _StatItem({required this.icon, required this.label, required this.value, required this.sub});
  final IconData icon;
  final String label;
  final String value;
  final String sub;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});
  final _StatItem stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Icon(stat.icon, size: 18, color: AppColors.greenBg),
          Text(stat.value,
              style: AppStyles.sectionTtl.copyWith(fontSize: 24, color: AppColors.white1)),
          Text(stat.label, style: AppStyles.tableTitle),
          Text(stat.sub, style: AppStyles.sans12White.copyWith(fontSize: 10, color: AppColors.stroke)),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: TextField(
            style: AppStyles.sans14w,
            decoration: InputDecoration(
              hintText: 'Search by city name, airport code, or manager...',
              hintStyle: AppStyles.sans12White,
              prefixIcon: const Icon(Icons.search, color: AppColors.stroke, size: 18),
              filled: true,
              fillColor: AppColors.bg1,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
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
        _FilterChip(label: 'All', isSelected: true),
        _FilterChip(label: 'Uzbekistan', isSelected: false),
        _FilterChip(label: 'China', isSelected: false),
        _FilterChip(label: 'In-Transit Only', isSelected: false),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.isSelected});
  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.greenBg.withValues(alpha: 0.2) : AppColors.bg1,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppColors.greenBg : AppColors.stroke,
        ),
      ),
      child: Text(
        label,
        style: AppStyles.sans12White.copyWith(
          color: isSelected ? AppColors.greenBg : AppColors.white2,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _LanesGrid extends StatelessWidget {
  const _LanesGrid({required this.destinations});
  final List<DestinationModel> destinations;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Text('Logistics Lanes (${destinations.length})',
            style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700, color: AppColors.white1)),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
          ),
          itemCount: destinations.length,
          itemBuilder: (context, i) => _LaneCard(dest: destinations[i]),
        ),
      ],
    );
  }
}

class _LaneCard extends StatelessWidget {
  const _LaneCard({required this.dest});
  final DestinationModel dest;

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusLabel;
    switch (dest.status) {
      case LaneStatus.highDemand:
        statusColor = Colors.orange.shade400;
        statusLabel = 'High Demand';
      case LaneStatus.maintenance:
        statusColor = AppColors.red;
        statusLabel = 'Maintenance';
      case LaneStatus.active:
        statusColor = AppColors.greenBg;
        statusLabel = 'Active';
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StatusBadge(label: statusLabel, color: statusColor),
              const Icon(Icons.more_horiz, color: AppColors.stroke, size: 18),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Text(dest.fromCode,
                  style: AppStyles.sectionTtl.copyWith(fontSize: 22)),
              const Icon(Icons.swap_horiz, size: 18, color: AppColors.stroke),
              Text(dest.toCode,
                  style: AppStyles.sectionTtl.copyWith(fontSize: 22)),
            ],
          ),
          Row(
            spacing: 6,
            children: [
              Text(dest.fromName, style: AppStyles.sans12White.copyWith(fontSize: 10)),
              const SizedBox.shrink(),
              Text(dest.toName, style: AppStyles.sans12White.copyWith(fontSize: 10)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ACTIVE FLIGHTS', style: AppStyles.tableTitle.copyWith(fontSize: 9, color: AppColors.stroke)),
                Text('${dest.activeFlights}', style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('CAPACITY', style: AppStyles.tableTitle.copyWith(fontSize: 9, color: AppColors.stroke)),
                Text('${dest.capacityPercent.toInt()}%',
                    style: AppStyles.sans14w.copyWith(
                      fontWeight: FontWeight.w700,
                      color: dest.capacityPercent >= 90 ? AppColors.red : AppColors.greenBg,
                    )),
              ]),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: dest.capacityPercent / 100,
              backgroundColor: AppColors.bg3,
              valueColor: AlwaysStoppedAnimation(
                dest.capacityPercent >= 90 ? AppColors.red : AppColors.greenBg,
              ),
              minHeight: 4,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(spacing: 4, children: [
                const Icon(Icons.person_outline, size: 12, color: AppColors.stroke),
                Text(dest.managerName, style: AppStyles.sans12White.copyWith(fontSize: 10)),
              ]),
              InkWell(
                onTap: () {},
                child: Row(spacing: 2, children: [
                  Text('Details', style: AppStyles.sans12Green.copyWith(fontSize: 11)),
                  const Icon(Icons.open_in_new, size: 10, color: AppColors.greenBg),
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickOverview extends StatelessWidget {
  const _QuickOverview({required this.destinations});
  final List<DestinationModel> destinations;

  @override
  Widget build(BuildContext context) {
    final first = destinations.isNotEmpty ? destinations.first : null;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: AppRadius.radius,
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(spacing: 6, children: [
                const Icon(Icons.info_outline, size: 16, color: AppColors.greenBg),
                Text('Quick Overview', style: AppStyles.sans14w.copyWith(
                    fontWeight: FontWeight.w700, color: AppColors.white1)),
              ]),
            ],
          ),
          if (first != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.bg2,
                borderRadius: AppRadius.radius,
                border: Border.all(color: AppColors.stroke),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Route Specifications',
                          style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700, color: AppColors.white1)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.bg3,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text('R-001', style: AppStyles.sans12White.copyWith(fontSize: 10)),
                      ),
                    ],
                  ),
                  Text('Detailed technical parameters for the ${first.fromCode} to ${first.toCode} logistics lane.',
                      style: AppStyles.sans12White.copyWith(color: AppColors.stroke)),
                  _OverviewField('DEPARTURE (ORIGIN)', 'Xian Xianyang\nZLXY'),
                  _OverviewField('ARRIVAL (DESTINATION)', 'Samarkand Intl\nUTSS'),
                  const Divider(color: AppColors.stroke, height: 1),
                  Text('ROUTE PERFORMANCE', style: AppStyles.tableTitle.copyWith(color: AppColors.stroke)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Weekly Growth', style: AppStyles.sans12White),
                      Text('+12.4%', style: AppStyles.sans12Green.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Avg. Transit Time', style: AppStyles.sans12White),
                      Text('14.2 hrs', style: AppStyles.sans12White.copyWith(color: AppColors.white1)),
                    ],
                  ),
                ],
              ),
            ),
          ],
          ActionButton(
            label: '+ Provision New Flight Link',
            isPrimary: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _OverviewField extends StatelessWidget {
  const _OverviewField(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.tableTitle.copyWith(fontSize: 9, color: AppColors.stroke)),
        Text(value, style: AppStyles.sans12White.copyWith(color: AppColors.white1, height: 1.4)),
      ],
    );
  }
}
