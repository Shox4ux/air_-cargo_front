import 'package:air_cargo_front/src/features/admin/data/model/worker_model.dart';
import 'package:air_cargo_front/src/features/admin/presentation/cubit/worker_cubit.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/action_button.dart';
import 'package:air_cargo_front/src/utils/widgets/section_header.dart';
import 'package:air_cargo_front/src/utils/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminList extends StatefulWidget {
  const AdminList({super.key});

  @override
  State<AdminList> createState() => _AdminListState();
}

class _AdminListState extends State<AdminList> {
  @override
  void initState() {
    super.initState();
    context.read<WorkerCubit>().loadWorkers();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkerCubit, WorkerState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              SectionHeader(
                title: 'Personnel Directory',
                subtitle: 'Manage and track AeroTrack staff assignments.',
                actions: [
                  ActionButton(label: 'Export CSV', icon: Icons.description_outlined, onTap: () {}),
                  ActionButton(label: 'Add New Worker', isPrimary: true, onTap: () {}),
                ],
              ),
              if (state.status == WorkerLoadStatus.loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(color: AppColors.greenBg),
                  ),
                )
              else
                _WorkerTable(workers: state.workers),
            ],
          ),
        );
      },
    );
  }
}

class _WorkerTable extends StatelessWidget {
  const _WorkerTable({required this.workers});
  final List<WorkerModel> workers;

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
          _TableHeader(),
          const Divider(height: 1, color: AppColors.stroke),
          ...workers.map((w) => _WorkerRow(worker: w)),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const cols = ['Worker Name', 'Role', 'Status', 'Contact', 'Location', 'Action'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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

class _WorkerRow extends StatelessWidget {
  const _WorkerRow({required this.worker});
  final WorkerModel worker;

  Color get _statusColor {
    switch (worker.status) {
      case WorkerStatus.onFlight:
        return AppColors.greenBg;
      case WorkerStatus.active:
        return AppColors.greenBg;
      case WorkerStatus.resting:
        return AppColors.stroke;
      case WorkerStatus.onLeave:
        return Colors.orange;
    }
  }

  String get _statusLabel {
    switch (worker.status) {
      case WorkerStatus.onFlight:
        return 'On Flight';
      case WorkerStatus.active:
        return 'Active';
      case WorkerStatus.resting:
        return 'Resting';
      case WorkerStatus.onLeave:
        return 'On Leave';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.stroke, width: 0.5)),
      ),
      child: Row(
        children: [
          // Worker Name
          Expanded(
            flex: 2,
            child: Row(
              spacing: 10,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.bg3,
                  child: Text(
                    worker.name.substring(0, 1),
                    style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(worker.name,
                          style: AppStyles.sans14w.copyWith(
                              color: AppColors.white1, fontWeight: FontWeight.w600)),
                      Text('ID: #ATR-${worker.id}', style: AppStyles.sans12White),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Role
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.bg3,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(worker.role,
                  style: AppStyles.sans12White.copyWith(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis),
            ),
          ),
          // Status
          Expanded(child: StatusBadge(label: _statusLabel, color: _statusColor)),
          // Contact
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Row(spacing: 4, children: [
                  const Icon(Icons.email_outlined, size: 11, color: AppColors.stroke),
                  Expanded(child: Text(worker.email,
                      style: AppStyles.sans12White.copyWith(fontSize: 10),
                      overflow: TextOverflow.ellipsis)),
                ]),
                Row(spacing: 4, children: [
                  const Icon(Icons.phone_outlined, size: 11, color: AppColors.stroke),
                  Text(worker.phone, style: AppStyles.sans12White.copyWith(fontSize: 10)),
                ]),
              ],
            ),
          ),
          // Location
          Expanded(
            child: Row(
              spacing: 4,
              children: [
                const Icon(Icons.location_on_outlined, size: 13, color: AppColors.stroke),
                Expanded(
                  child: Text(worker.location,
                      style: AppStyles.sans12White, overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
          // Action
          Expanded(
            child: ActionButton(label: 'Edit', icon: Icons.edit_outlined, onTap: () {}),
          ),
        ],
      ),
    );
  }
}
