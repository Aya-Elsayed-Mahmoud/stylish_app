import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "- OR Continue with -",
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: AppColors.blackGray),
      ),
    );
  }
}
