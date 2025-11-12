part of 'recent_activity_bloc.dart';

class RecentActivityState {}

class RecentMessagesLoading extends RecentActivityState {}

class RecentMessagesLoaded extends RecentActivityState {
  final List<UserMessageModel> messages;

  RecentMessagesLoaded(this.messages);
}

class RecentMessagesError extends RecentActivityState {
  final String message;

  RecentMessagesError(this.message);
}
