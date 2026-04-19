import 'package:air_cargo_front/src/home/widget/app_logo.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';

class AppBarx extends StatelessWidget implements PreferredSizeWidget {
  const AppBarx({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bg1,
      elevation: 0,
      centerTitle: false,
      title: AppLogo(),
      shape: Border(bottom: BorderSide(color: AppColors.stroke, width: 1)),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
