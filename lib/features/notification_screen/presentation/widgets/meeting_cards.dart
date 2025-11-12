import 'package:app/core/constants/agora_app_id.dart';
import 'package:app/features/notification_screen/presentation/cubit/meeting_notification_cubit.dart';
import 'package:app/features/room_call/presentation/pages/video_call.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Widget meetingCard(
    Map<String, dynamic> meeting, bool isNow, BuildContext context) {
  return Container(
    width: 160,
    margin: const EdgeInsets.only(right: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFF2B2B40),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          meeting['title'] ?? '',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Text(
          meeting['subtitle'] ?? '',
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 12,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            if (isNow) {
              context
                  .read<MeetingNotificationCubit>()
                  .startMeetingIfScheduled(meeting['title']);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => StudyMeetScreen(
                    channel: AgoraIds.agorachannel,
                    channelName: meeting['title'],
                    enableVoiceChat: meeting['enableVoiceChat'],
                    enableVideoChat: meeting['enableVideoChat'],
                  ),
                ),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: isNow ? Colors.green : Colors.orangeAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            isNow ? "Join Now" : "Upcoming",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}
