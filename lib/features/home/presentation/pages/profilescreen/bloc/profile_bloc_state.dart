part of 'profile_bloc_bloc.dart';

abstract class ProfileBlocState {}

class ProfileBlocInitial extends ProfileBlocState {}

class ProfileBlocLoading extends ProfileBlocState {}

class ProfileBlocLoaded extends ProfileBlocState {
  final UserModel user;

  ProfileBlocLoaded(this.user);
}

class ProfileBlocError extends ProfileBlocState {
  final String message;

  ProfileBlocError(this.message);
}
