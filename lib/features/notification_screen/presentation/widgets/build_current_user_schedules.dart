import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';
import 'package:app/features/notification_screen/presentation/widgets/meeting_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Widget buildYourSchedulesList(
    List<Map<String, dynamic>> schedules, BuildContext context) {
  return SizedBox(
    height: 200,
    child: ListView.builder(
      itemCount: schedules.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final meeting = schedules[index];
        final isNow = context
            .read<MeetingNotificationCubit>()
            .isMeetingNow(meeting['scheduledDateTime']);
        ;
        return meetingCard(meeting, isNow, context);
      },
    ),
  );
}
