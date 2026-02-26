import 'package:flutter/material.dart';
import 'package:stylish_app/core/theme/app_colors.dart';

class DotsIndicator extends StatelessWidget {
  final int currentIndex;
  final int length;

  const DotsIndicator({
    super.key,
    required this.currentIndex,
    required this.length,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentIndex == index ? size.width * 0.08 : size.width * 0.02,
          height: size.width * 0.02,
          decoration: BoxDecoration(
            color: currentIndex == index
                ? AppColors.navyBlue
                : AppColors.navyBlue.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
