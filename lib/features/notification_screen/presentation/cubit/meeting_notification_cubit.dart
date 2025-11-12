import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'meeting_notification_state.dart';

class MeetingNotificationCubit extends Cubit<MeetingNotificationState> {
  MeetingNotificationCubit(this.currentUserId)
      : super(MeetingNotificationInitial());

  final String currentUserId;
  StreamSubscription? _subscription;

  void listenToMeetings() {
    final collection = FirebaseFirestore.instance.collection('rooms');

    _subscription = collection.snapshots().listen((snapshot) {
      final scheduledMeetings = snapshot.docs
          .map((doc) {
            final data = doc.data();

            if (data['startOption'] != "Schedule Later") return null;
            final scheduledTime = data['scheduledDateTime'];

            return {
              'title': data['roomName'] ?? 'Untitled Meeting',
              'subtitle': _formatDateTimeReadable(scheduledTime),
              'createdBy': data['createdBy'],
              'time': _formatTimeOnly(scheduledTime),
              'scheduledDateTime': scheduledTime,
              'scheduledParticipants':
                  List<String>.from(data['scheduledParticipants'] ?? []),
              'isNotification': data['isNotification'],
              'isLive': data['isLive'] ?? false,
              'startOption': data['startOption'] ?? 'Schedule Later',
            };
          })
          .where((element) => element != null)
          .toList();

      if (scheduledMeetings.isNotEmpty) {
        emit(MeetingNotificationLoaded(
            scheduledMeetings.cast<Map<String, dynamic>>()));
      } else {
        emit(MeetingNotificationEmpty());
      }
    });
  }
  Future<void>makeNotificationASRead()async{
    final collection = FirebaseFirestore.instance.collection('rooms');

  }

  String _formatDateTimeReadable(dynamic timestamp) {
    if (timestamp is! Timestamp) return 'Unknown date';
    final dateTime = timestamp.toDate();
    return 'Scheduled at ${DateFormat('MMM d, yyyy - hh:mm a').format(dateTime)}';
  }

  String _formatTimeOnly(dynamic timestamp) {
    if (timestamp is! Timestamp) return '';
    final dateTime = timestamp.toDate();
    return DateFormat('hh:mm a').format(dateTime);
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

  Future<void> startMeetingIfScheduled(String roomId) async {
    final docRef = FirebaseFirestore.instance.collection('rooms').doc(roomId);

    final docSnapshot = await docRef.get();
    if (!docSnapshot.exists) return;

    final data = docSnapshot.data()!;
    if (data['startOption'] == "Schedule Later") {
      await docRef.update({'isLive': true});
    }
  }

  bool isMeetingNow(dynamic timestamp) {
    if (timestamp is! Timestamp) return false;
    final scheduledTime = timestamp.toDate();
    final now = DateTime.now();

    return now.isAfter(scheduledTime) || now.isAtSameMomentAs(scheduledTime);
  }
}
