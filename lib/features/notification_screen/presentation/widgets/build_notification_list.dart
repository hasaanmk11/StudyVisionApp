import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';
import 'package:app/features/notification_screen/presentation/widgets/meeting_title_btns.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Widget buildNotificationList(
    List<Map<String, dynamic>> notifications, BuildContext context) {
  return ListView.builder(
    itemCount: notifications.length,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemBuilder: (context, index) {
      final meeting = notifications[index];
      final isNow = context
          .read<MeetingNotificationCubit>()
          .isMeetingNow(meeting['scheduledDateTime']);
      return meetingTile(meeting, isNow, context);
    },
  );
}
