import 'package:app/core/constants/agora_app_id.dart';
import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/available_tags.dart';
import 'package:app/core/constants/create_rooms_listerns.dart';
import 'package:app/core/constants/size.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_bloc.dart';
import 'package:app/features/create_room/presentation/pages/bloc/create_room_bloc_state.dart';
import 'package:app/features/create_room/presentation/pages/widgets/app_bar_tile.dart';
import 'package:app/features/create_room/presentation/pages/widgets/create_room_header_section.dart';
import 'package:app/features/create_room/presentation/pages/widgets/create_room_tag_section.dart';
import 'package:app/features/create_room/presentation/pages/widgets/room_details_section.dart';
import 'package:app/features/create_room/presentation/pages/widgets/start_section.dart';
import 'package:app/features/create_room/presentation/pages/widgets/tags_section.dart';
import 'package:app/features/create_room/presentation/pages/widgets/titles.dart';
import 'package:app/features/create_room/presentation/pages/widgets/toogle_section.dart';
import 'package:app/features/room_call/presentation/pages/video_call.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateStudyRoomScreen extends StatefulWidget {
  const CreateStudyRoomScreen({super.key});

  @override
  State<CreateStudyRoomScreen> createState() => _CreateStudyRoomScreenState();
}

class _CreateStudyRoomScreenState extends State<CreateStudyRoomScreen> {
  final TextEditingController roomNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateRoomBlocBloc, CreateRoomBlocState>(
      listener: (context, state) {
        if (state is CreateRoomSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => StudyMeetScreen(
                channel: AgoraIds.agorachannel,
                channelName: roomNameController.text,
                enableVideoChat: state.enableVideoChat.value,
                enableVoiceChat: state.enableVoiceChat.value,
              ),
            ),
          );
        } else if (state is CreateRoomFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Room name cannot be empty",
                style: AppBaseTextStyle.customHeadlineStyle.copyWith(
                  fontSize: 10,
                  color: AppColors.greyColor,
                ),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.mainScreensColor,
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0A0F),
          elevation: 0,
          title: const AppBarTile(),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.whiteColor),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RoomHeaderSection(
                  roomNameController: roomNameController,
                  imageNotifier: CreateRoomsListerns.imageNotifier,
                ),
                buildSectionTitle("Room Details"),
                RoomDetailsSection(
                  roomNameController: roomNameController,
                  descriptionController: descriptionController,
                ),
                const SizedBox(height: 24),
                buildSectionTitle("Tags"),
                TagsSection(
                  availableTags: AvailableTags.availableTags,
                  selectedTags: CreateRoomsListerns.selectedTags,
                ),
                const SizedBox(height: 24),
                buildSectionTitle("Privacy Settings"),
                PrivacySection(
                  privacy: CreateRoomsListerns.privacy,
                  selectedParticipants:
                      CreateRoomsListerns.selectedParticipants,
                ),
                AppSize.h24,
                ValueListenableBuilder2<String, DateTime?>(
                  first: CreateRoomsListerns.startOption,
                  second: CreateRoomsListerns.scheduledDateTime,
                  builder: (context, startOpt, schedule, _) =>
                      buildStartOptionCard(
                    context,
                    startOpt,
                    schedule,
                    CreateRoomsListerns.startOption,
                    CreateRoomsListerns.scheduledDateTime,
                  ),
                ),
                AppSize.h24,
                ToolsSection(
                  uploadedImageInCloud:
                      CreateRoomsListerns.uploadedImageInCloud,
                  allowPhotoShare: CreateRoomsListerns.allowPhotoShare,
                  enableVoiceChat: CreateRoomsListerns.enableVoiceChat,
                  enableDrawing: CreateRoomsListerns.enableDrawing,
                  enableVideoChat: CreateRoomsListerns.enableVideoChat,
                  roomNameController: roomNameController,
                  descriptionController: descriptionController,
                  privacy: CreateRoomsListerns.privacy,
                  selectedParticipants:
                      CreateRoomsListerns.selectedParticipants,
                  selectedTags: CreateRoomsListerns.selectedTags,
                  startOption: CreateRoomsListerns.startOption,
                  scheduledDateTime: CreateRoomsListerns.scheduledDateTime,
                  imageNotifier: CreateRoomsListerns.imageNotifier,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ValueListenableBuilder2<A, B> extends StatelessWidget {
  final ValueNotifier<A> first;
  final ValueNotifier<B> second;
  final Widget Function(BuildContext, A, B, Widget?) builder;

  const ValueListenableBuilder2({
    super.key,
    required this.first,
    required this.second,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<A>(
      valueListenable: first,
      builder: (context, valueA, child) {
        return ValueListenableBuilder<B>(
          valueListenable: second,
          builder: (context, valueB, child) {
            return builder(context, valueA, valueB, child);
          },
        );
      },
    );
  }
}
