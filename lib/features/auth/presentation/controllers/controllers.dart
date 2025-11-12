import 'package:flutter/material.dart';

class SingUpFormController {
  static final signUpformKey = GlobalKey<FormState>();
    static final loginFormKey = GlobalKey<FormState>();

  static final nameController = TextEditingController();
  static final emailController = TextEditingController();
  static final passwordController = TextEditingController();
  static final confirmPasswordController = TextEditingController();

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}

class LoginFromController{
    static final formKey = GlobalKey<FormState>();
  static final TextEditingController emailController = TextEditingController();
  static final TextEditingController passwordController = TextEditingController();
}