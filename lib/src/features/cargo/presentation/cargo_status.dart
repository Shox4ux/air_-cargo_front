import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:flutter/material.dart';

class CargoStatus extends StatelessWidget {
  const CargoStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Cargo Status Management", style: AppStyles.sectionTtl),
        Text(
          "Monitor real-time lifecycle tracking of all shipments across logistics hubs.",
          style: AppStyles.mainSubTtl,
        ),
      ],
    );
  }
}
