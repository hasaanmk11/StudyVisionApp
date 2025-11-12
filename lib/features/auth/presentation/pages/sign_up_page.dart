import 'package:app/core/constants/app_text.dart';
import 'package:app/core/widgets/divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/size.dart';
import 'package:app/core/validators/validators.dart';
import 'package:app/features/auth/presentation/bloc/signin/auth_bloc.dart';
import 'package:app/features/auth/presentation/controllers/controllers.dart';
import 'package:app/features/auth/presentation/widgets/app_icon.dart';
import 'package:app/features/auth/presentation/widgets/app_text_feild.dart';

import 'package:app/features/auth/presentation/widgets/google_auth_card.dart';
import 'package:app/features/auth/presentation/widgets/signup_and_login_button.dart';
import 'package:app/features/auth/presentation/widgets/login_redirect_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    SingUpFormController.nameController.clear();
    SingUpFormController.emailController.clear();
    SingUpFormController.passwordController.clear();
    SingUpFormController.confirmPasswordController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.balckColor,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess || state is AuthGoogleSuccess) {
            Navigator.of(context).pushReplacementNamed('/login');
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  const AppIcon(),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.mainBgColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Text(
                            "Welcome To",
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Center(
                            child: AppTextStyle(
                          fontSize: 15,
                        )),
                        const SizedBox(height: 30),

                        AppTextField(
                          controller: SingUpFormController.nameController,
                          label: "Name",
                          hint: "Enter your name",
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                                  ? "Enter name"
                                  : null,
                        ),
                        AppSize.h16,

                        /// Email
                        AppTextField(
                          controller: SingUpFormController.emailController,
                          label: "Email",
                          hint: "Enter your email",
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Enter email";
                            }
                            if (!Validators.emailRegex.hasMatch(value.trim())) {
                              return "Enter a valid email";
                            }
                            return null;
                          },
                        ),
                        AppSize.h16,

                        /// Password
                        AppTextField(
                          controller: SingUpFormController.passwordController,
                          label: "Password",
                          hint: "Enter your password",
                          obscureText: true,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter password";
                            }
                            if (value.length < 6) {
                              return "Password must be at least 6 characters";
                            }
                            return null;
                          },
                        ),
                        AppSize.h16,

                        AppTextField(
                          controller:
                              SingUpFormController.confirmPasswordController,
                          label: "Confirm Password",
                          hint: "Re-enter your password",
                          obscureText: true,
                          textInputAction: TextInputAction.done,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Confirm your password";
                            }
                            if (value !=
                                SingUpFormController.passwordController.text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),

                        SignupAndLoginButton(
                          formKey: formKey,
                          emailController: SingUpFormController.emailController,
                          passwordController:
                              SingUpFormController.passwordController,
                          nameController: SingUpFormController.nameController,
                          isLoading: state is AuthLoading,
                        ),
                        AppSize.h16,

                        buildDivider(),
                        AppSize.h16,

                        GoogleAuthCardSignup(ctx: context),
                        const SizedBox(height: 20),

                        buildLoginRedirect(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
