import 'package:flutter/material.dart';
import 'package:stylish_app/core/theme/app_colors.dart';
import 'package:stylish_app/features/auth/presentation/widgets/social_type.dart';

class SocialButton extends StatelessWidget {
  final SocialType type;
  final VoidCallback? onTap;

  const SocialButton({super.key, required this.type, this.onTap});

  Color _getColor() {
    switch (type) {
      case SocialType.facebook:
        return Colors.blue;
      case SocialType.google:
        return Colors.red;
      case SocialType.apple:
        return Colors.black;
    }
  }

  IconData _getIcon() {
    switch (type) {
      case SocialType.facebook:
        return Icons.facebook_sharp;
      case SocialType.google:
        return Icons.g_mobiledata;
      case SocialType.apple:
        return Icons.apple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size.width * 0.13,
        height: size.height * 0.13,
        decoration: BoxDecoration(
          color: AppColors.lightPink,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.pinkRed),
        ),
        child: Icon(_getIcon(), color: _getColor(), size: 28),
      ),
    );
  }
}
