import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';
import 'package:app/core/firebase/get_current_user_id.dart';

class NotificationGreenCard extends StatelessWidget {
  const NotificationGreenCard({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUserId = GetCurrentUserId.currentUserId;

    return BlocBuilder<MeetingNotificationCubit, MeetingNotificationState>(
      builder: (context, state) {
        if (state is! MeetingNotificationLoaded) {
          return const SizedBox();
        }

        final hasNotification = state.meetings.any((meeting) {
          final createdBy = meeting['createdBy'];
          final isNotification = meeting['isNotification'] == true;

          final participants = (meeting['scheduledParticipants'] ?? []) as List;
          final isUserInvolved = createdBy == currentUserId ||
              participants.contains(currentUserId);

          return isNotification && isUserInvolved;
        });

        if (!hasNotification) return const SizedBox();

        return Positioned(
          right: 10,
          top: 10,
          child: Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}
