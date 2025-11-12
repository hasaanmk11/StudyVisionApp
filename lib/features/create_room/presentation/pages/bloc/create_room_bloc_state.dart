import 'package:flutter/material.dart';

class CreateRoomBlocState {}

class CreateRoomBlocInitial extends CreateRoomBlocState {}

class CreateRoomLoading extends CreateRoomBlocState {}

class CreateRoomSuccess extends CreateRoomBlocState {
  final ValueNotifier<bool> enableVoiceChat;
  final ValueNotifier<bool> enableVideoChat;
  CreateRoomSuccess(
      {required this.enableVideoChat, required this.enableVoiceChat});
}

class CreateRoomFailure extends CreateRoomBlocState {
  final String message;

  CreateRoomFailure(this.message);
}
