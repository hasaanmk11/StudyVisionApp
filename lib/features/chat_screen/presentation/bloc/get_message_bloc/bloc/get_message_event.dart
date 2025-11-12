part of 'get_message_bloc.dart';

class GetMessageEvent {
  final String id; // receiver user id
  final String currentUserId; // logged-in user id

  GetMessageEvent(this.id, this.currentUserId);
}
