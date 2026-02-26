import 'package:flutter/material.dart';
import 'package:stylish_app/core/theme/app_colors.dart';
import 'package:stylish_app/features/%20onboarding/presentation/screens/widgets/dots_indicator.dart';
import 'package:stylish_app/features/%20onboarding/presentation/screens/widgets/invisible_button.dart';
import 'package:stylish_app/features/%20onboarding/presentation/screens/widgets/onboarding_page.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../data/datasource/onboarding_local_datasource.dart';
import '../../data/repository/onboarding_repository_impl.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  final repository = OnboardingRepositoryImpl(OnboardingLocalDataSource());

  final List<Map<String, String>> pages = const [
    {
      "image": "assets/images/fashion shop-rafiki 1.svg",
      "title": "Choose Products",
      "desc":
          "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
    },
    {
      "image": "assets/images/Sales consulting-pana 1.svg",
      "title": "Make Payment",
      "desc":
          "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
    },
    {
      "image": "assets/images/get-your-order.svg",
      "title": "Get your order",
      "desc":
          "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
    },
  ];

  int get totalPages => pages.length;

  Future<void> finishOnboarding() async {
    await repository.completeOnboarding();
    if (!mounted) return;
    context.pushNamedAndRemoveUntil(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Current page indicator
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${currentIndex + 1}",
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: AppColors.primary),
                        ),
                        TextSpan(
                          text: "/$totalPages",
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: AppColors.semiGray),
                        ),
                      ],
                    ),
                  ),
                  // Skip Button
                  InvisibleButton(
                    onTap: finishOnboarding,
                    text: "Skip",
                    color: AppColors.navyBlue,
                  ),
                ],
              ),
            ),

            // PageView
            Expanded(
              flex: 7,
              child: PageView.builder(
                controller: controller,
                itemCount: totalPages,
                onPageChanged: (index) => setState(() => currentIndex = index),
                itemBuilder: (_, index) => OnboardingPage(
                  image: pages[index]["image"]!,
                  title: pages[index]["title"]!,
                  desc: pages[index]["desc"]!,
                ),
              ),
            ),
            verticalSpace(context, 0.04),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
              child: SizedBox(
                width: double.infinity,
                height: size.height * 0.07,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Prev
                    currentIndex == 0
                        ? verticalSpace(context, 0.6)
                        : InvisibleButton(
                            onTap: () {
                              controller.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                            text: "Prev",
                            color: AppColors.lightGray,
                          ),

                    // Dots Indicator
                    Expanded(
                      child: Center(
                        child: DotsIndicator(
                          currentIndex: currentIndex,
                          length: totalPages,
                        ),
                      ),
                    ),

                    // Next / Get Started
                    InvisibleButton(
                      onTap: () {
                        if (currentIndex == totalPages - 1) {
                          finishOnboarding();
                        } else {
                          controller.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      text: currentIndex == totalPages - 1
                          ? "Get Started"
                          : "Next",
                      color: AppColors.pinkRed,
                    ),
                  ],
                ),
              ),
            ),
            verticalSpace(context, 0.05),
          ],
        ),
      ),
    );
  }
}
