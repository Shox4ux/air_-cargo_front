import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:flutter/material.dart';

class FlightList extends StatelessWidget {
  const FlightList({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Flight List", style: AppStyles.appTtl));
  }
}
