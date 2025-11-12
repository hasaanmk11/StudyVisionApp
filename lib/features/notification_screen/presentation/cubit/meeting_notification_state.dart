part of 'meeting_notification_cubit.dart';

@immutable
abstract class MeetingNotificationState {}

class MeetingNotificationInitial extends MeetingNotificationState {}

class MeetingNotificationLoaded extends MeetingNotificationState {
  final List<Map<String, dynamic>> meetings;

  MeetingNotificationLoaded(this.meetings);
}

class MeetingNotificationEmpty extends MeetingNotificationState {}
