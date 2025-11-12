import 'package:app/core/constants/agora_app_id.dart';
import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/widgets/app_bar.dart';
import 'package:app/core/widgets/app_main_button_style.dart';
import 'package:app/features/join_room/presentation/cubit/join_room_cubit.dart';
import 'package:app/features/room_call/presentation/pages/video_call.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class JoinRoomScreen extends StatefulWidget {
  final String? roomName;
  const JoinRoomScreen({super.key, this.roomName});

  @override
  State<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends State<JoinRoomScreen> {
  late final TextEditingController roomController =
      TextEditingController(text: widget.roomName);
  late JoinRoomCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = JoinRoomCubit();
  }

  @override
  void dispose() {
    roomController.dispose();
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: BlocConsumer<JoinRoomCubit, JoinRoomState>(
        listener: (context, state) {
          if (state is JoinRoomError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is JoinRoomRequestSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Join request sent. Waiting for approval..."),
              ),
            );
          }
        },
        builder: (context, state) {
          final roomName = roomController.text.trim();

          return Scaffold(
            backgroundColor: Colors.black,
            appBar: buildAppBar(context, "Join Room"),
            body: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        "Enter Room Name",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      const SizedBox(height: 10),
                      EnterRoomNameField(roomController: roomController),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: () {
                          if (roomController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Please enter a room name")),
                            );
                            return;
                          }

                          if (state is! JoinRoomLoading &&
                              state is! JoinRoomRequestSent) {
                            cubit.sendJoinRequest(roomController.text.trim());
                          }
                        },
                        child: AppMainButtonStyle(
                          customButtonStyle: AppBaseTextStyle
                              .customHeadlineStyle
                              .copyWith(fontSize: 15),
                          text: state is JoinRoomLoading
                              ? "Sending..."
                              : state is JoinRoomRequestSent
                                  ? "Waiting for Approval..."
                                  : "Join Room",
                        ),
                      ),
                    ],
                  ),
                ),
                if (state is JoinRoomRequestSent && roomName.isNotEmpty)
                  StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("rooms")
                        .doc(roomName)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData || !snapshot.data!.exists) {
                        return const SizedBox.shrink();
                      }

                      final data =
                          snapshot.data!.data() as Map<String, dynamic>;
                      final participants = data['participants'] ?? [];
                      final enableVideoChat = data['enableVideoChat'];
                      final enableVoiceChat = data['enableVoiceChat'];

                      if (participants.contains(cubit.currentUserId)) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => StudyMeetScreen(
                                channel: AgoraIds.agorachannel,
                                channelName: roomName,
                                enableVoiceChat: enableVoiceChat ?? false,
                                enableVideoChat: enableVideoChat ?? false,
                              ),
                            ),
                          );
                        });
                      }

                      return const SizedBox.shrink();
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class EnterRoomNameField extends StatelessWidget {
  final TextEditingController roomController;

  const EnterRoomNameField({super.key, required this.roomController});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: roomController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: "Room Name",
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.black54,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
