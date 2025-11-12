import 'package:app/features/create_room/presentation/pages/widgets/create_room_tool_section.dart';
import 'package:app/features/create_room/presentation/pages/widgets/toggle_card.dart';
import 'package:flutter/material.dart';

class ToolsSection extends StatelessWidget {
  final ValueNotifier<bool> allowPhotoShare;
  final ValueNotifier<bool> enableVoiceChat;
  final ValueNotifier<bool> enableDrawing;
  final ValueNotifier<bool> enableVideoChat;

  final TextEditingController roomNameController;
  final TextEditingController descriptionController;
  final ValueNotifier<String> privacy;
  final ValueNotifier<int> selectedParticipants;
  final ValueNotifier<List<String>> selectedTags;
  final ValueNotifier<String> startOption;
  final ValueNotifier<DateTime?> scheduledDateTime;
  final ValueNotifier<String> imageNotifier;
  final ValueNotifier<dynamic> uploadedImageInCloud;

  const ToolsSection({
    super.key,
    required this.allowPhotoShare,
    required this.enableVoiceChat,
    required this.enableDrawing,
    required this.enableVideoChat,
    required this.roomNameController,
    required this.descriptionController,
    required this.privacy,
    required this.selectedParticipants,
    required this.selectedTags,
    required this.startOption,
    required this.scheduledDateTime,
    required this.imageNotifier,
    required this.uploadedImageInCloud,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildToolToggleCard(
          icon: Icons.upload_file,
          iconColorBg: const Color(0xFF6755DE),
          title: "Allow Photo Share",
          description: "Members can upload and share study materials",
          valueNotifier: allowPhotoShare,
        ),
        buildToolToggleCard(
          icon: Icons.mic,
          iconColorBg: const Color(0xFF3DD689),
          title: "Enable Voice Chat Only",
          description: "Allow voice communication in study sessions",
          valueNotifier: enableVoiceChat,
          onChanged: (newValue) {
            enableVoiceChat.value = newValue;
            if (newValue) enableVideoChat.value = false;
          },
        ),
        buildToolToggleCard(
          icon: Icons.videocam,
          iconColorBg: Colors.deepOrange,
          title: "Enable Video Chat",
          description: "Allow video communication in study sessions",
          valueNotifier: enableVideoChat,
          onChanged: (newValue) {
            enableVideoChat.value = newValue;
            if (newValue) enableVoiceChat.value = false;
          },
        ),
        StartNowOrScheduleLaterWidgets(
          scheduledDateTime: scheduledDateTime,
          roomNameController: roomNameController,
          descriptionController: descriptionController,
          privacy: privacy,
          allowPhotoShare: allowPhotoShare,
          enableVoiceChat: enableVoiceChat,
          enableDrawing: enableDrawing,
          enableVideoChat: enableVideoChat,
          selectedParticipants: selectedParticipants,
          selectedTags: selectedTags,
          startOption: startOption,
          imageNotifier: imageNotifier,
          uploadedImageInCloud: uploadedImageInCloud,
        ),
      ],
    );
  }
}
