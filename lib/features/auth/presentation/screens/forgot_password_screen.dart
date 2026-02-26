import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish_app/core/helpers/spacing.dart';

import '../../../../core/theme/app_colors.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/primary_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final TextEditingController emailController;
  bool _errorShown = false;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      _showSnackBar("Please enter your email", isError: true);
      return;
    }

    _errorShown = false;
    context.read<AuthCubit>().resetPassword(email: email);
  }

  void _goBackToLogin() {
    if (!mounted) return;
    Navigator.pop(context);
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: isError ? Colors.red.shade400 : Colors.green.shade400,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: _goBackToLogin,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: BlocConsumer<AuthCubit, AuthState>(
            listenWhen: (previous, current) =>
                current is AuthError || current is AuthPasswordResetSuccess,
            listener: (context, state) {
              if (state is AuthPasswordResetSuccess) {
                emailController.clear();
                _showSnackBar(
                  "If an account exists, check your email to reset password",
                  isError: false,
                );

                Future.delayed(const Duration(seconds: 2), () {
                  if (!mounted) return;
                  context.read<AuthCubit>().resetState();
                  _goBackToLogin();
                });
              } else if (state is AuthError && !_errorShown) {
                _errorShown = true;
                _showSnackBar(state.message, isError: true);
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
                      "Forgot\npassword?",
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    verticalSpace(context, 0.04),
                    AuthTextField(
                      controller: emailController,
                      hint: "Enter your email address",
                      icon: Icons.email,
                    ),
                    verticalSpace(context, 0.03),
                    RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.labelSmall,
                        children: [
                          const TextSpan(text: "*"),
                          TextSpan(
                            text:
                                " We will send you a message to set or reset your new password",
                            style: TextStyle(color: AppColors.darkGray),
                          ),
                        ],
                      ),
                    ),
                    verticalSpace(context, 0.04),
                    PrimaryButton(
                      onPressed: isLoading ? null : _resetPassword,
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
                              "Submit",
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(color: Colors.white),
                            ),
                    ),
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
