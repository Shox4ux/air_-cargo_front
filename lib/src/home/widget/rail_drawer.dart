import 'package:air_cargo_front/src/features/cargo/presentation/cargo_status.dart';
import 'package:air_cargo_front/src/features/client/presentation/client_list.dart';
import 'package:air_cargo_front/src/features/destinations/presentation/destination_list.dart';
import 'package:air_cargo_front/src/features/flight/presentation/flight_list.dart';
import 'package:air_cargo_front/src/features/admin/presentation/admin_list.dart';
import 'package:air_cargo_front/src/home/presentation/bloc/drawer_cubit.dart';
import 'package:air_cargo_front/src/home/utils/drawer_item.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:air_cargo_front/src/utils/consts/app_icons.dart';
import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:air_cargo_front/src/utils/widgets/svg_holder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RailDrawer extends StatelessWidget {
  RailDrawer({super.key});

  final List<DrawerItem> dItems = [
    DrawerItem(title: "Cargo Status", icon: AppIcons.menu),
    DrawerItem(title: "Flights", icon: AppIcons.plane),
    DrawerItem(title: "Clients", icon: AppIcons.clients),
    DrawerItem(title: "Destinations", icon: AppIcons.location),
    DrawerItem(title: "Workers", icon: AppIcons.workers),
  ];

  final screens = [
    const CargoStatus(),
    const FlightList(),
    const ClientList(),
    const DestinationList(),
    const AdminList(),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DrawerCubit>();
    final cubit = context.read<DrawerCubit>();
    return Row(
      children: [
        NavigationRail(
          extended: state.isExpanded,
          backgroundColor: AppColors.bg2,
          unselectedIconTheme: const IconThemeData(color: AppColors.white2),
          selectedIconTheme: const IconThemeData(color: AppColors.iconGreen),
          unselectedLabelTextStyle: const TextStyle(color: AppColors.white2),
          selectedLabelTextStyle: AppStyles.sans14Green,
          indicatorColor: AppColors.iconGreen,
          selectedIndex: state.index,
          onDestinationSelected: (int i) {
            cubit.changeIndex(i);
            cubit.changeScreen(screens[i]);
          },
          leading: IconButton(
            icon: SvgHolder(
              iconPath: state.isExpanded ? AppIcons.left : AppIcons.right,
            ),
            onPressed: () => cubit.changeIsExpanded(!state.isExpanded),
          ),
          destinations: List.generate(
            dItems.length,
            (i) => NavigationRailDestination(
              icon: SvgHolder(iconPath: dItems[i].icon),
              label: Text(dItems[i].title),
            ),
          ),
        ),
        const VerticalDivider(thickness: 1, width: 1, color: AppColors.stroke),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(32),
            child: state.screen,
          ),
        ),
      ],
    );
  }
}
