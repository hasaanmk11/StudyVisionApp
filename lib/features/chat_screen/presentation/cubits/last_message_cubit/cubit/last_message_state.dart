part of 'last_message_cubit.dart';

@immutable
abstract class LastMessageState {}

class LastMessageInitial extends LastMessageState {}

class LastMessageLoaded extends LastMessageState {
  final Map<String, String> messages;
  LastMessageLoaded(this.messages);
}
