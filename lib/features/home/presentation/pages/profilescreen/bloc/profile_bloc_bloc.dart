import 'dart:developer' as developer;

import 'package:app/features/auth/data/models/user_model.dart';
import 'package:app/features/auth/domain/entities/user.dart';
import 'package:app/features/home/domain/usecases/user_info.dart';

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart' hide UserInfo;

part 'profile_bloc_event.dart';
part 'profile_bloc_state.dart';

class ProfileBlocBloc extends Bloc<ProfileBlocEvent, ProfileBlocState> {
  final UserInfo userInfoUsecase;

  ProfileBlocBloc(this.userInfoUsecase) : super(ProfileBlocInitial()) {
    on<GetUserInfo>((event, emit) async {
      emit(ProfileBlocLoading());
      try {
        final user = await userInfoUsecase.call();
        emit(ProfileBlocLoaded(user));
      } catch (e, stackTrace) {
        developer.log('Get user info error: $e', stackTrace: stackTrace);
        emit(ProfileBlocError('Failed to fetch user info: $e'));
      }
    });
  }
}
