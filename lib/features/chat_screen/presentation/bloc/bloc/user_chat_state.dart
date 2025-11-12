part of 'user_chat_bloc.dart';

class UserChatState {
  final List<UserChatModel> userModel;
  UserChatState(this.userModel);
}

class UserChatInitial extends UserChatState {
  UserChatInitial() : super([]);
}

class UserChatError extends UserChatState {
  final String message;
  UserChatError(this.message) : super([]);
}
