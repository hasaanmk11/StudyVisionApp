import 'package:app/features/auth/presentation/bloc/signin/auth_bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoogleAuthCardSignup extends StatelessWidget {
  BuildContext ctx;
  GoogleAuthCardSignup({super.key, required this.ctx});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: Image.asset("assets/icons/google-logo.png", height: 20),
        label: const Text("Sign up with Google"),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          backgroundColor: const Color(0xFF1A1F2C),
          foregroundColor: Colors.white,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          _handleGoogleSignIn(ctx);
        },
      ),
    );
  }
}

Future<void> _handleGoogleSignIn(BuildContext ctx) async {
  BlocProvider.of<AuthBloc>(ctx).add(GoogleUserCreated());
}
