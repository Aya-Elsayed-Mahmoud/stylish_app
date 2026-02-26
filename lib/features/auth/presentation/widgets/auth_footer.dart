import 'package:flutter/material.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/font_weight_helper.dart';

class AuthFooter extends StatelessWidget {
  final String text1;
  final String text2;
  final String routeName;

  AuthFooter({
    required this.text1,
    required this.text2,
    required this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text1,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.darkGray,
            fontWeight: FontWeightHelper.regular,
          ),
        ),
        TextButton(
          onPressed: () {
            context.pushNamed(routeName);
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            text2,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.pinkRed,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
