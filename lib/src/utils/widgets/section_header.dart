import 'package:air_cargo_front/src/utils/consts/app_styles.dart';
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.actions = const [],
  });

  final String title;
  final String subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppStyles.sectionTtl),
              const SizedBox(height: 4),
              Text(subtitle, style: AppStyles.mainSubTtl),
            ],
          ),
        ),
        if (actions.isNotEmpty)
          Row(spacing: 12, children: actions),
      ],
    );
  }
}
