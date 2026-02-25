import 'package:flutter/material.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
import 'core/theme/app_theme.dart';
import 'features/ onboarding/data/datasource/onboarding_local_datasource.dart';

class StylishApp extends StatelessWidget {
  const StylishApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: OnboardingLocalDataSource().isCompleted(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(context),
          initialRoute: snapshot.data! ? Routes.home : Routes.onboarding,
          onGenerateRoute: AppRouter.generateRoute,
        );
      },
    );
  }
}