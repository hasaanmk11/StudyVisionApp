import 'dart:io';



abstract class ChatEvent {}

class SendMessageEvent extends ChatEvent {
  final String message;

  SendMessageEvent(this.message);
}

class SendImageEvent extends ChatEvent {
  final File image;
  final String? description;
  SendImageEvent(this.image, [this.description]);
}

