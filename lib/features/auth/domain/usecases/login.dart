import 'package:app/features/auth/domain/repositories/auth_repo.dart';
import 'package:flutter/material.dart';

import '../entities/user.dart';

class Login {
  final AuthRepository repository;

  Login(this.repository);

  Future<User> call( String email, String password) {
    return repository.login(email, password);
  }

   Future<User> callGoogleLogin() {
    return repository.googleLogin();
  }

  Future<void> callForgetPassword(
      BuildContext ctx, TextEditingController emailController) {
    return repository.forgetPassWordRepo(ctx,emailController);
  }



}
