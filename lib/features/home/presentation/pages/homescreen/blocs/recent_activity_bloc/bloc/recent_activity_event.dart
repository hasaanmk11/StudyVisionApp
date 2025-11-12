part of 'recent_activity_bloc.dart';

 class RecentActivityEvent {}

class LoadRecentMessages extends RecentActivityEvent {
  final String currentUserId;

  LoadRecentMessages(this.currentUserId);
}
