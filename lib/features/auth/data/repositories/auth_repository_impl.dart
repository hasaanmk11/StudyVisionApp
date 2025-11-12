import 'package:app/features/auth/data/datasources/uth_remote_data_source.dart';
import 'package:app/features/auth/domain/repositories/auth_repo.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<User> login(String email, String password) {
    return remoteDataSource.login(email, password);
  }

  @override
  Future<User> signup(String name, String email, String password) {
    return remoteDataSource.signup(name, email, password);
  }

  @override
  Future<User> googleLogin() {
    return remoteDataSource.googleLogin();
  }

  @override
  Future<User> googlesignup() {
    return remoteDataSource.googleSigUp();
  }

  @override
  Future<void> forgetPassWordRepo(
      BuildContext ctx, TextEditingController emailController) async {
    remoteDataSource.forgetPasswordData(ctx, emailController);
  }
}
