part of 'video_call_chat_bloc.dart';

abstract class VideoCallChatState {}

class VideoCallChatInitial extends VideoCallChatState {}

class VideoCallChatLoading extends VideoCallChatState {}

class VideoCallChatLoaded extends VideoCallChatState {
  final List<Message> messages;
  VideoCallChatLoaded(this.messages);
}

class VideoCallChatError extends VideoCallChatState {
  final String error;
  VideoCallChatError(this.error);
}
