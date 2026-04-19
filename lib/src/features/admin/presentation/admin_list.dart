import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:flutter/material.dart';

class AdminList extends StatelessWidget {
  const AdminList({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Worker List", style: AppStyles.appTtl));
  }
}
