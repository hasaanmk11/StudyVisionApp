import 'package:app/core/firebase/get_current_user_id.dart';
import 'package:app/features/home/presentation/pages/profilescreen/profile_screen.dart';

import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';
import 'package:app/features/notification_screen/presentation/widgets/build_current_user_schedules.dart';
import 'package:app/features/notification_screen/presentation/widgets/build_notification_list.dart';
import 'package:app/features/notification_screen/presentation/widgets/section_titile.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  bool isMeetingNow(dynamic timestamp) {
    if (timestamp is! Timestamp) return false;
    final scheduledTime = timestamp.toDate();
    final now = DateTime.now();
    return now.isAfter(scheduledTime) || now.isAtSameMomentAs(scheduledTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A27),
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InkWell(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    )),
                child: const Icon(Icons.settings, color: Colors.white)),
          ),
        ],
      ),
      body: BlocBuilder<MeetingNotificationCubit, MeetingNotificationState>(
        builder: (context, state) {
          if (state is MeetingNotificationInitial) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          } else if (state is MeetingNotificationLoaded) {
            final meetings = state.meetings;

            if (meetings.isEmpty) {
              return const Center(
                child: Text(
                  "No scheduled meetings yet",
                  style: TextStyle(color: Colors.grey),
                ),
              );
            }

            final notifications = meetings
                .where((meeting) =>
                    (meeting['scheduledParticipants'] as List)
                        .contains(GetCurrentUserId.currentUserId) &&
                    meeting['createdBy'] != GetCurrentUserId.currentUserId)
                .toList();

            final yourSchedules = meetings
                .where((meeting) =>
                    meeting['createdBy'] == GetCurrentUserId.currentUserId)
                .toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle("Notifications"),
                  const SizedBox(height: 12),
                  notifications.isEmpty
                      ? const Text(
                          "No notifications for you",
                          style: TextStyle(color: Colors.grey),
                        )
                      : buildNotificationList(notifications, context),
                  const SizedBox(height: 24),
                  sectionTitle("Your Schedules"),
                  const SizedBox(height: 12),
                  yourSchedules.isEmpty
                      ? const Text(
                          "No scheduled meetings created by you",
                          style: TextStyle(color: Colors.grey),
                        )
                      : buildYourSchedulesList(yourSchedules, context),
                ],
              ),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
