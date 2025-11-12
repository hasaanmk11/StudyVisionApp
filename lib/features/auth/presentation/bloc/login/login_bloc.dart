import 'package:app/core/firebase/fire_store.dart';
import 'package:app/features/auth/domain/usecases/login.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final Login loginUsecase;

  LoginBloc(this.loginUsecase) : super(LoginInitial()) {
    on<Loginuser>((event, emit) async {
      emit(LoginLoading());

      try {
        final user = await loginUsecase.call(event.email, event.password);

        final userDoc =
            await FireStore.fireStore.collection('users').doc(user.id).get();

        if (userDoc.exists) {
          emit(LoginSuccess());
        } else {
          await FirebaseAuth.instance.signOut();
          emit(LoginFailure('User data not found. Please sign up.'));
        }
      } on FirebaseAuthException catch (e) {
        String message;
        switch (e.code) {
          case 'user-not-found':
            message = 'No user found with this email.';
            break;
          case 'wrong-password':
            message = 'Incorrect password.';
            break;
          case 'invalid-email':
            message = 'Invalid email format.';
            break;
          case 'too-many-requests':
            message = 'Too many attempts. Please try again later.';
            break;
          default:
            message = 'Login failed: ${e.message ?? "Unknown error"}';
        }
        emit(LoginFailure(message));
      } catch (e) {
        emit(LoginFailure('An unexpected error occurred.'));
      }
    });

    on<GoogleCreateUserWithLogin>((event, emit) async {
      emit(LoginLoading());

      try {
        final user = await loginUsecase.callGoogleLogin();

        if (user.id.isEmpty) {
          emit(LoginFailure("Google sign-in failed. No user ID found."));
          return;
        }

        final userDoc =
            await FireStore.fireStore.collection('users').doc(user.id).get();

        if (userDoc.exists) {
          emit(LoginSuccess());
        } else {
          await FirebaseAuth.instance.signOut();
          emit(LoginFailure("User not found in database. Please sign up."));
        }
      } catch (e) {
        await FirebaseAuth.instance.signOut();
        emit(LoginFailure("Google sign-in error: $e"));
      }
    });
    on<ForgetPassWord>((event, emit) async {
      
      await loginUsecase.callForgetPassword(event.ctx,event.email);
      
    });
      
  }
}
