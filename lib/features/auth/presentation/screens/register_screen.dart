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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;

  String? emailError;
  String? passwordError;
  String? confirmPasswordError;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  void _register() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    setState(() {
      emailError = AuthValidator.validateEmail(email);
      passwordError = AuthValidator.validatePassword(password);
      confirmPasswordError = AuthValidator.validateConfirmPassword(
        password,
        confirmPassword,
      );
    });

    if (emailError != null ||
        passwordError != null ||
        confirmPasswordError != null) {
      return;
    }

    context.read<AuthCubit>().register(email: email, password: password);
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
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    verticalSpace(context, 0.04),
                    Text(
                      "Create an\naccount",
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

                    verticalSpace(context, 0.025),

                    AuthTextField(
                      controller: confirmPasswordController,
                      hint: "Confirm Password",
                      icon: Icons.lock,
                      isPassword: true,
                      errorText: confirmPasswordError,
                    ),

                    verticalSpace(context, 0.04),
                    RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodySmall,
                        children: [
                          const TextSpan(text: "By clicking the "),
                          TextSpan(
                            text: "Register",
                            style: TextStyle(color: AppColors.pinkRed),
                          ),
                          const TextSpan(
                            text: " button, you agree to the public offer",
                          ),
                        ],
                      ),
                    ),
                    verticalSpace(context, 0.04),
                    PrimaryButton(
                      onPressed: state is AuthLoading ? null : _register,
                      child: state is AuthLoading
                          ? SizedBox(
                              height: size.height * 0.03,
                              width: size.width * 0.05,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              "Create Account",
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(color: Colors.white),
                            ),
                    ),
                    verticalSpace(context, 0.03),
                    verticalSpace(context, 0.02),
                    const OrDivider(),
                    verticalSpace(context, 0.03),
                    const SocialRow(),
                    verticalSpace(context, 0.05),
                    AuthFooter(
                      text1: "I Already Have an Account ",
                      text2: "Login",
                      routeName: Routes.login,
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
