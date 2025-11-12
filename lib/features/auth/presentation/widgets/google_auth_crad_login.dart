import 'package:app/features/auth/presentation/bloc/login/login_bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GoogleAuthCardLogin extends StatelessWidget {
  BuildContext ctx;
  GoogleAuthCardLogin({super.key, required this.ctx});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        icon: Image.asset("assets/icons/google-logo.png", height: 20),
        label: const Text("Login with Google"),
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
          _handleGoogleLogin(ctx);
        },
      ),
    );
  }
}


Future<void> _handleGoogleLogin(BuildContext ctx) async {
  BlocProvider.of<LoginBloc>(ctx).add(GoogleCreateUserWithLogin());
}
