part of 'video_call_chat_bloc.dart';

 class VideoCallChatEvent {}


class SendMessageeEvemt extends VideoCallChatEvent{
final Message message;
SendMessageeEvemt(this.message);
}

class GetMessagesFromFirebase extends VideoCallChatEvent{
  final roomId;
  GetMessagesFromFirebase(this.roomId)
;}