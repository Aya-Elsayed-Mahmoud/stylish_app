import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
import 'core/theme/app_theme.dart';
import 'features/ onboarding/data/datasource/onboarding_local_datasource.dart';
import 'features/auth/data/datasource/auth_remote_datasource.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/repository/auth_repository_impl.dart';
class StylishApp extends StatelessWidget {
  const StylishApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: OnboardingLocalDataSource().isCompleted(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox();
        }

        final onboardingCompleted = snapshot.data!;
        final user = FirebaseAuth.instance.currentUser;

        String initialRoute;

        if (!onboardingCompleted) {
          initialRoute = Routes.onboarding;
        } else if (user == null) {
          initialRoute = Routes.login;
        } else {
          initialRoute = Routes.home;
        }

        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  AuthCubit(
                    AuthRepositoryImpl(
                      AuthRemoteDataSource(),
                    ),
                  ),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme(context),
            initialRoute: initialRoute,
            onGenerateRoute: AppRouter.generateRoute,
          ),
        );
      },
    );
  }
}