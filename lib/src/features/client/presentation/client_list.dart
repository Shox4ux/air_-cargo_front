import 'package:air_cargo_front/src/features/client/data/model/client_response.dart';
import 'package:air_cargo_front/src/features/client/presentation/cubit/client_cubit.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_radius.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/action_button.dart';
import 'package:air_cargo_front/src/utils/widgets/section_header.dart';
import 'package:air_cargo_front/src/utils/widgets/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientList extends StatefulWidget {
  const ClientList({super.key});

  @override
  State<ClientList> createState() => _ClientListState();
}

class _ClientListState extends State<ClientList> {
  @override
  void initState() {
    super.initState();
    context.read<ClientCubit>().getClients();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClientCubit, ClientState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              SectionHeader(
                title: 'Client Management',
                subtitle: 'Manage your global client directory and logistics history.',
                actions: [
                  ActionButton(
                    label: '+ Add New Client',
                    isPrimary: true,
                    onTap: () {},
                  ),
                ],
              ),
              _SearchBar(),
              if (state.status == ClientStStatus.loading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(color: AppColors.greenBg),
                  ),
                )
              else if (state.status == ClientStStatus.error)
                Center(child: Text(state.message, style: AppStyles.sans14w))
              else
                _ClientTable(clients: state.clients),
            ],
          ),
        );
      },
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
              hintText: 'Search clients by name, phone number, or ID...',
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
        ActionButton(label: 'Filters', icon: Icons.tune, onTap: () {}),
      ],
    );
  }
}

class _ClientTable extends StatelessWidget {
  const _ClientTable({required this.clients});
  final List<ClientResponse> clients;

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
          ...clients.map((c) => _ClientRow(client: c)),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const cols = ['Client Name', 'Primary Contact', 'Shipping Address', 'Cargoes', 'Status', 'Actions'];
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

class _ClientRow extends StatelessWidget {
  const _ClientRow({required this.client});
  final ClientResponse client;

  @override
  Widget build(BuildContext context) {
    final isActive = client.isActive ?? false;
    final cargoes = 0; // Would come from aggregated data
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.stroke, width: 0.5)),
      ),
      child: Row(
        children: [
          // Client Name
          Expanded(
            flex: 2,
            child: Row(
              spacing: 10,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.bg3,
                  child: Text(
                    (client.fullName ?? client.firstName ?? '?').substring(0, 1),
                    style: AppStyles.sans14w.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(client.fullName ?? client.firstName ?? 'Unknown',
                          style: AppStyles.sans14w.copyWith(
                              color: AppColors.white1, fontWeight: FontWeight.w600)),
                      Text(client.specialId ?? '—', style: AppStyles.sans12White),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Contact
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                if (client.phone1 != null)
                  Row(spacing: 4, children: [
                    const Icon(Icons.phone_outlined, size: 12, color: AppColors.greenBg),
                    Text(client.phone1!, style: AppStyles.sans12White),
                  ]),
              ],
            ),
          ),
          // Address
          Expanded(
            child: Row(
              spacing: 4,
              children: [
                const Icon(Icons.location_on_outlined, size: 12, color: AppColors.stroke),
                Expanded(
                  child: Text(
                    client.address ?? '—',
                    style: AppStyles.sans12White,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          // Cargoes
          Expanded(
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.bg3,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text('$cargoes',
                  style: AppStyles.sans12White.copyWith(fontWeight: FontWeight.w700)),
            ),
          ),
          // Status
          Expanded(
            child: StatusBadge(
              label: isActive ? 'active' : 'inactive',
              color: isActive ? AppColors.greenBg : AppColors.stroke,
            ),
          ),
          // Actions
          Expanded(
            child: Row(
              spacing: 8,
              children: [
                ActionButton(
                  label: 'Track',
                  icon: Icons.gps_fixed,
                  onTap: () {},
                ),
                const Icon(Icons.more_vert, color: AppColors.stroke, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
