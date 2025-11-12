import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/auth/presentation/bloc/signin/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupAndLoginButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController nameController;
  final bool isLoading;

  const SignupAndLoginButton({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.nameController,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.commenGradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            if (formKey.currentState!.validate()) {
              BlocProvider.of<AuthBloc>(context).add(
                CreateUser(
                  name: nameController.text.trim(),
                  email: emailController.text.trim().toLowerCase(),
                  password: passwordController.text.trim(),
                ),
              );
            }
          },
          child: isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  "Signup",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
        ),
      ),
    );
  }
}
