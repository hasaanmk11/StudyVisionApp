import 'dart:developer' as developer;
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/features/auth/domain/usecases/sign_up.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final Signup signupusecase;

  AuthBloc(this.signupusecase) : super(AuthInitial()) {
    on<CreateUser>((event, emit) async {
      emit(AuthLoading()); 

      try {
        final user = await signupusecase.call(
          event.name,
          event.email,
          event.password,
        );

        final userDoc = await FireStore.fireStore
            .collection('users')
            .doc(user.id)
            .get();

        if (userDoc.exists) {
          emit(AuthSuccess());
        } else {
          await FirebaseAuth.instance.signOut();
          emit(AuthFailure('User data not found after signup.'));
        }
      } on FirebaseAuthException catch (e) {
        String message;
        switch (e.code) {
          case 'email-already-in-use':
            message = 'This email is already registered.';
            break;
          case 'invalid-email':
            message = 'Invalid email format.';
            break;
          case 'weak-password':
            message = 'Password is too weak.';
            break;
          case 'operation-not-allowed':
            message = 'Signup is disabled. Please contact support.';
            break;
          default:
            message = 'Signup failed: ${e.message ?? "Unknown error"}';
        }
        emit(AuthFailure(message));
      } on FirebaseException catch (e) {
        emit(AuthFailure('Firestore error: ${e.message ?? "Unknown error"}'));
      } catch (e, stackTrace) {
        developer.log('Signup error: $e', stackTrace: stackTrace);
        emit(AuthFailure('An unexpected error occurred: $e'));
      }
    });

    on<GoogleUserCreated>((event, emit) async {
      emit(AuthLoading()); 

      try {
        final user = await signupusecase.googleAuthcall();

        final userDoc = await FireStore.fireStore
            .collection('users')
            .doc(user.id)
            .get();

        if (userDoc.exists) {
          emit(AuthGoogleSuccess());
        } else {
          emit(AuthFailure('User not found after Google signup.'));
        }
      } catch (e) {
        emit(AuthFailure('Google signup failed: $e'));
      }
    });
  }
}
