import '../../domain/entities/message.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {
  final List<Message> messages;
  ChatInitial(this.messages);
}

class ChatLoading extends ChatState {
  final List<Message> messages; 
  ChatLoading(this.messages);
}

class ChatSuccess extends ChatState {
  final List<Message> messages;
  ChatSuccess(this.messages);
}

class ChatError extends ChatState {
  final String error;
  final List<Message> messages; 
  ChatError(this.error, this.messages);
}
