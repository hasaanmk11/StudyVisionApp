import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/create_rooms_listerns.dart';
import 'package:app/features/room_call/presentation/controllers/cubit/record_room_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecordRoomWidget extends StatelessWidget {
  final String roomName;
  const RecordRoomWidget({super.key, required this.roomName});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: CreateRoomsListerns.isRecordingStarted,
      builder: (context, isRecording, child) {
        if (!isRecording) {
          return GestureDetector(
            onTap: () async {
              await context.read<RecordRoomCubit>().startRecording(context);
            },
            child: Text(
              "Record Class",
              style: AppBaseTextStyle.customHeadlineStyle.copyWith(
                fontSize: 12,
                color: Colors.greenAccent,
              ),
            ),
          );
        } else {
          return GestureDetector(
            onTap: () async {
              await context
                  .read<RecordRoomCubit>()
                  .stopRecording(context, roomName);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
                Text(
                  "Stop Recording",
                  style: AppBaseTextStyle.customHeadlineStyle.copyWith(
                    fontSize: 12,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}

Widget emojiButton(VoidCallback onTap, String emoji) {
  return GestureDetector(
    onTap: onTap,
    child: TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.8, end: 1.0),
      duration: const Duration(milliseconds: 400),
      curve: Curves.elasticOut,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Text(emoji, style: const TextStyle(fontSize: 22)),
    ),
  );
}
