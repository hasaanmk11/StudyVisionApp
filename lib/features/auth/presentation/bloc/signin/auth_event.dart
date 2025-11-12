part of 'auth_bloc.dart';

abstract class AuthEvent {}

class CreateUser extends AuthEvent {
  final String name;
  final String email;
  final String password;

  CreateUser({required this.name, required this.email, required this.password});
}

class GoogleUserCreated extends AuthEvent {}


