part of 'get_message_bloc.dart';

abstract class GetMessageState {
  const GetMessageState();
}

class GetMessageInitial extends GetMessageState {}

class GetMessageStateSeparate extends GetMessageState {
  final List<UserMessageModel> myMessages;
  final List<UserMessageModel> otherMessages;

  const GetMessageStateSeparate({
    required this.myMessages,
    required this.otherMessages,
  });
}
