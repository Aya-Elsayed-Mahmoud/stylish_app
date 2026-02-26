import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish_app/core/theme/app_colors.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../validation/auth_validator.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_footer.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/or_divider.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_login_row.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  String? emailError;
  String? passwordError;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setState(() {
      emailError = null;
      passwordError = null;
    });
  }

  void _login() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    setState(() {
      emailError = AuthValidator.validateEmail(email);
      passwordError = AuthValidator.validatePassword(password);
    });

    if (emailError != null || passwordError != null) return;

    context.read<AuthCubit>().login(email: email, password: password);
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: AppColors.pinkRed,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess) {
                context.pushReplacementNamed(Routes.home);
              } else if (state is AuthError) {
                _showError(state.message);
              }
            },
            builder: (context, state) {
              final isLoading = state is AuthLoading;

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    verticalSpace(context, 0.04),
                    Text(
                      "Welcome\nBack!",
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    verticalSpace(context, 0.04),
                    AuthTextField(
                      controller: emailController,
                      hint: "Username or Email",
                      icon: Icons.person,
                      errorText: emailError,
                    ),
                    verticalSpace(context, 0.025),
                    AuthTextField(
                      controller: passwordController,
                      hint: "Password",
                      icon: Icons.lock,
                      isPassword: true,
                      errorText: passwordError,
                    ),
                    verticalSpace(context, 0.01),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () =>
                            context.pushNamed(Routes.forgotPassword),
                        child: Text(
                          "Forgot Password?",
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ),
                    ),
                    verticalSpace(context, 0.01),
                    PrimaryButton(
                      onPressed: isLoading ? null : _login,
                      child: isLoading
                          ? SizedBox(
                              height: size.height * 0.03,
                              width: size.width * 0.05,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              "Login",
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(color: Colors.white),
                            ),
                    ),
                    verticalSpace(context, 0.05),
                    const OrDivider(),
                    verticalSpace(context, 0.03),
                    const SocialRow(),
                    verticalSpace(context, 0.05),
                    AuthFooter(
                      text1: "Create An Account ",
                      text2: "Sign Up",
                      routeName: Routes.register,
                    ),
                    verticalSpace(context, 0.03),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
