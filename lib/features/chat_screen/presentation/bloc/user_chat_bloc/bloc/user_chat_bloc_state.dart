part of 'user_chat_bloc_bloc.dart';

class UserChatBlocState {
   List<UserMessageModel>UserChatModelState;
   UserChatBlocState(this.UserChatModelState);
}

class UserChatBlocInitial extends UserChatBlocState {
  UserChatBlocInitial():super([]);
}
