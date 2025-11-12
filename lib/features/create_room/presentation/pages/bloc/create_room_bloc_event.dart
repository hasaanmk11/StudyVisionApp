import 'package:app/features/create_room/domain/entities/study_room_model.dart';
import 'package:flutter/material.dart';

abstract class CreateRoomEvent {}

class CreateRoomPressed extends CreateRoomEvent {
  final Room room;
    final ValueNotifier<bool> enableVoiceChat;
      final ValueNotifier<bool> enableVideoChat;

  CreateRoomPressed(this.room, this.enableVoiceChat, this.enableVideoChat);
}
