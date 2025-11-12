part of 'message_cubit.dart';

@immutable
sealed class MessageState {}

final class MessageInitial extends MessageState {}

final class MessageLoading extends MessageState {}

final class MessageDeleted extends MessageState {
  final String docId;
  MessageDeleted(this.docId);
}

final class MessageUpdated extends MessageState {
  final String docId;
  final String newText;
  MessageUpdated(this.docId, this.newText);
}

final class MessageError extends MessageState {
  final String message;
  MessageError(this.message);
}
