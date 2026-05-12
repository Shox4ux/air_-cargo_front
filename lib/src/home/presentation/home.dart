import 'package:air_cargo_front/src/home/widget/app_barx.dart';
import 'package:air_cargo_front/src/home/widget/rail_drawer.dart';
import 'package:air_cargo_front/src/utils/consts/app_colors.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainGreen,
      appBar: AppBarx(),
      body: RailDrawer(),
    );
  }
}
