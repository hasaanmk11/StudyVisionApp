import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/size.dart';
import 'package:app/core/validators/validators.dart';
import 'package:app/core/widgets/divider.dart';
import 'package:app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:app/features/auth/presentation/controllers/controllers.dart';
import 'package:app/features/auth/presentation/pages/forget_pass.dart';
import 'package:app/features/auth/presentation/widgets/app_icon.dart';

import 'package:app/features/auth/presentation/widgets/field_decration.dart';
import 'package:app/features/auth/presentation/widgets/google_auth_crad_login.dart';
import 'package:app/features/home/presentation/pages/infoscreen/user_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void dispose() {
    LoginFromController.emailController.clear();
    LoginFromController.passwordController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(),
              const SizedBox(height: 30),
              Form(
                key: LoginFromController.formKey,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.mainBgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Welcome back!",
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Email",
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                      const SizedBox(height: 5),
                      TextFormField(
                        controller: LoginFromController.emailController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter email";
                          }
                          if (!Validators.emailRegex.hasMatch(value)) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                        decoration: fieldDecoration("name@example.com"),
                      ),
                      AppSize.h16,
                      Text(
                        "Password",
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                      const SizedBox(height: 5),
                      TextFormField(
                        controller: LoginFromController.passwordController,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                        decoration:
                            fieldDecoration("Enter your password").copyWith(
                          suffixIcon: IconButton(
                            icon: const Icon(
                              Icons.visibility_off,
                              color: Colors.grey,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ),
                      AppSize.h6,
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ForgotPasswordPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Forgot Password?",
                            style: GoogleFonts.poppins(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      AppSize.h16,
                      BlocConsumer<LoginBloc, LoginState>(
                        listener: (context, state) {
                          if (state is LoginSuccess) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UserInfoPage(),
                              ),
                              (Route<dynamic> route) => false,
                            );
                          }
                          if (state is LoginFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(state.message)),
                            );
                          }
                        },
                        builder: (context, state) {
                          return SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: state is LoginLoading
                                  ? null
                                  : () {
                                      if (LoginFromController
                                          .formKey.currentState!
                                          .validate()) {
                                        BlocProvider.of<LoginBloc>(context).add(
                                          Loginuser(
                                            email: LoginFromController
                                                .emailController.text
                                                .trim(),
                                            password: LoginFromController
                                                .passwordController.text
                                                .trim(),
                                          ),
                                        );
                                      }
                                    },
                              child: state is LoginLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text(
                                      "Login",
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                            ),
                          );
                        },
                      ),
                      AppSize.h16,
                      buildDivider(),
                      AppSize.h16,
                      GoogleAuthCardLogin(ctx: context),
                      const SizedBox(height: 20),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade400,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, "/signup");
                              },
                              child: Text(
                                "Sign Up",
                                style: GoogleFonts.poppins(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
