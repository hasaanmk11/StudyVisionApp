part of 'user_chat_bloc_bloc.dart';

class UserChatBlocEvent {
  final String id;
  final UserMessageModel messageModel;
  UserChatBlocEvent(this.id, this.messageModel);
}

