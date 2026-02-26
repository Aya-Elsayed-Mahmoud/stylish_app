import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stylish_app/features/auth/presentation/widgets/social_type.dart';

import '../cubit/auth_cubit.dart';
import 'social_button.dart';

class SocialRow extends StatelessWidget {
  const SocialRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SocialButton(
          type: SocialType.google,
          onTap: () => context.read<AuthCubit>().signInWithGoogle(),
        ),
        SocialButton(type: SocialType.apple, onTap: () {}),
        SocialButton(type: SocialType.facebook, onTap: () {}),
      ],
    );
  }
}
