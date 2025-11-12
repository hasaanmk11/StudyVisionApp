import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/widgets/app_main_button_style.dart';
import 'package:app/features/create_room/data/model/study_room.dart';
import 'package:app/features/create_room/domain/entities/study_room_model.dart';

import 'package:app/features/create_room/presentation/pages/add_user_schedul.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_bloc.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_event.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StartNowOrScheduleLaterWidgets extends StatelessWidget {
  const StartNowOrScheduleLaterWidgets({
    super.key,
    required this.scheduledDateTime,
    required this.roomNameController,
    required this.descriptionController,
    required this.privacy,
    required this.allowPhotoShare,
    required this.enableVoiceChat,
    required this.enableDrawing,
    required this.enableVideoChat,
    required this.selectedParticipants,
    required this.selectedTags,
    required this.startOption,
    required this.imageNotifier,
    required this.uploadedImageInCloud,
  });

  final ValueNotifier<DateTime?> scheduledDateTime;
  final TextEditingController roomNameController;
  final ValueNotifier<dynamic> uploadedImageInCloud;
  final TextEditingController descriptionController;
  final ValueNotifier<String> privacy;
  final ValueNotifier<bool> allowPhotoShare;
  final ValueNotifier<bool> enableVoiceChat;
  final ValueNotifier<bool> enableDrawing;
  final ValueNotifier<bool> enableVideoChat;
  final ValueNotifier<int> selectedParticipants;
  final ValueNotifier<List<String>> selectedTags;
  final ValueNotifier<String> startOption;
  final ValueNotifier<String> imageNotifier;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DateTime?>(
      valueListenable: scheduledDateTime,
      builder: (context, schedule, _) {
        if (schedule != null) {
          return InkWell(
            onTap: () {
              final currentUserId = FirebaseAuth.instance.currentUser!.uid;

              final model = RoomModel(
                  roomName: roomNameController.text.trim(),
                  description: descriptionController.text.trim(),
                  createdBy: currentUserId,
                  privacy: privacy.value,
                  allowPhotoShare: allowPhotoShare.value,
                  enableVoiceChat: enableVoiceChat.value,
                  enableDrawing: enableDrawing.value,
                  enableVideoChat: enableVideoChat.value,
                  maxParticipants: selectedParticipants.value,
                  tags: selectedTags.value,
                  startOption: startOption.value,
                  scheduledDateTime: schedule,
                  image: uploadedImageInCloud.value,
                  isLive: false,
                  isNotificationRed: true);
              FirebaseFirestore.instance
                  .collection('rooms')
                  .doc(roomNameController.text)
                  .set(model.toMap());
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => SearchUsersScreen(
                  roomId: roomNameController.text,
                ),
              ));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "Room '${model.roomName}' scheduled for "
                    "${schedule.month}/${schedule.day} "
                    "${schedule.hour}:${schedule.minute.toString().padLeft(2, '0')}",
                  ),
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            child: AppMainButtonStyle(
              customButtonStyle:
                  AppBaseTextStyle.customHeadlineStyle.copyWith(fontSize: 15),
              text: "Scheduled",
            ),
          );
        } else {
          return InkWell(
            onTap: () {
              final currentUserId = FirebaseAuth.instance.currentUser!.uid;
              Room room = Room(
                  roomName: roomNameController.text.trim(),
                  description: descriptionController.text.trim(),
                  createdBy: currentUserId,
                  privacy: privacy.value,
                  allowPhotoShare: allowPhotoShare.value,
                  enableVoiceChat: enableVoiceChat.value,
                  enableDrawing: enableDrawing.value,
                  enableVideoChat: enableVideoChat.value,
                  maxParticipants: selectedParticipants.value,
                  tags: selectedTags.value,
                  startOption: startOption.value,
                  scheduledDateTime: null,
                  image: uploadedImageInCloud.value,
                  isLive: true,
                  isNotificationRed: true);

              context.read<CreateRoomBlocBloc>().add(
                  CreateRoomPressed(room, enableVoiceChat, enableVideoChat));
            },
            child: AppMainButtonStyle(
              customButtonStyle:
                  AppBaseTextStyle.customHeadlineStyle.copyWith(fontSize: 15),
              text: "Create Study Room",
            ),
          );
        }
      },
    );
  }
}
