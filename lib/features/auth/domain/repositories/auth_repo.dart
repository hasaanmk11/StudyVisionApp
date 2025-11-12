import 'package:flutter/material.dart';

import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<User> signup(String name, String email, String password);
  Future<User> googlesignup();
  Future<User> googleLogin();
  Future<void> forgetPassWordRepo(
      BuildContext ctx, TextEditingController emailController);
}
