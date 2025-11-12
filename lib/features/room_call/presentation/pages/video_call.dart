import 'dart:async';
import 'package:app/core/constants/agora_app_id.dart';
import 'package:app/core/constants/app_colors.dart';

import 'package:app/features/room_call/presentation/bloc/video_call_chat_bloc.dart';
import 'package:app/features/room_call/presentation/controllers/room_cubits/cubit/rooms_cubit_cubit.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_bloc.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_event.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_state.dart';
import 'package:app/features/room_call/presentation/widgets/build_bottom_controlers.dart';
import 'package:app/features/room_call/presentation/widgets/build_chat_popup.dart';
import 'package:app/features/room_call/presentation/widgets/build_latest_msg.dart';
import 'package:app/features/room_call/presentation/widgets/join_request_panel.dart';
import 'package:app/features/room_call/presentation/widgets/local_video.dart';
import 'package:app/features/room_call/presentation/widgets/remote_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StudyMeetScreen extends StatefulWidget {
  final String channelName;
  final String channel;
  final bool enableVoiceChat;
  final bool enableVideoChat;

  const StudyMeetScreen({
    super.key,
    required this.channel,
    required this.channelName,
    required this.enableVoiceChat,
    required this.enableVideoChat,
  });

  @override
  State<StudyMeetScreen> createState() => _StudyMeetScreenState();
}

class _StudyMeetScreenState extends State<StudyMeetScreen> {
  final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;

  final ValueNotifier<bool> localJoinedNotifier = ValueNotifier(false);
  final ValueNotifier<bool> showChatPopupNotifier = ValueNotifier(false);
  final ValueNotifier<String> latestMsg = ValueNotifier('');

  // ✅ Store multiple remote user IDs
  final ValueNotifier<List<int>> remoteUidsNotifier = ValueNotifier([]);

  final TextEditingController chatController = TextEditingController();
  late VideCallBloc videoCallBloc;
  late RoomsCubitCubit roomsCubit;

  StreamSubscription<int?>? _remoteUserSub;

  @override
  void initState() {
    super.initState();
    videoCallBloc = context.read<VideCallBloc>();
    roomsCubit = RoomsCubitCubit();

    videoCallBloc.add(InitAgoraEvent(AgoraIds.appId));
    roomsCubit.loadUserImage();
    roomsCubit.getParticipantsWithImages(widget.channelName);

    videoCallBloc.stream.listen((state) {
      if (state is VideoCallInitialized) {
        videoCallBloc.add(JoinChannelEvent(AgoraIds.token, widget.channel, 0));
      } else if (state is ChannelJoined) {
        localJoinedNotifier.value = true;
      } else if (state is RemoteUserJoined) {
        final currentList = List<int>.from(remoteUidsNotifier.value);
        if (!currentList.contains(state.uid)) {
          currentList.add(state.uid);
          remoteUidsNotifier.value = currentList;
        }
      } else if (state is RemoteUserLeft) {
        final currentList = List<int>.from(remoteUidsNotifier.value);
        currentList.remove(state);
        remoteUidsNotifier.value = currentList;
      }
    });

    _remoteUserSub =
        videoCallBloc.remoteDataSource.remoteUserStream.listen((uid) {
      final currentList = List<int>.from(remoteUidsNotifier.value);
      if (uid != null && !currentList.contains(uid)) {
        currentList.add(uid);
      } else if (uid == null) {
        currentList.clear();
      }
      remoteUidsNotifier.value = currentList;
    });

    context
        .read<VideoCallChatBloc>()
        .add(GetMessagesFromFirebase(widget.channelName));
  }

  @override
  void dispose() {
    _remoteUserSub?.cancel();
    videoCallBloc.add(LeaveChannelEvent());
    chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainScreensColor,
      appBar: AppBar(
        backgroundColor: AppColors.mainScreensColor,
        title: Text("Channel: ${widget.channelName}"),
        actions: [
          IconButton(
            onPressed: () => roomsCubit.shareMeeting(widget.channel),
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      body: BlocListener<VideoCallChatBloc, VideoCallChatState>(
        listener: (context, state) {
          if (state is VideoCallChatLoaded && state.messages.isNotEmpty) {
            if (state.messages.last.senderId != currentUserId) {
              latestMsg.value = state.messages.last.text;
              Future.delayed(const Duration(seconds: 3)).then(
                (_) => latestMsg.value = '',
              );
            }
          }
        },
        child: SizedBox.expand(
          child: Stack(
            children: [
              ValueListenableBuilder<List<int>>(
                valueListenable: remoteUidsNotifier,
                builder: (_, uids, __) {
                  final totalUsers = uids.length + 1;

                  if (totalUsers == 1) {
                    return localVideo(
                      localJoinedNotifier: localJoinedNotifier,
                      videoCallBloc: videoCallBloc,
                      cameraOnNotifier: roomsCubit.cameraOnNotifier,
                      enableVoiceChat: ValueNotifier(widget.enableVoiceChat),
                      userImageUrl: roomsCubit.userImageUrl,
                    );
                  }

                  if (uids.length == 1) {
                    return Stack(
                      children: [
                        Positioned.fill(
                          child: remoteVideo(
                            remoteUidNotifier: ValueNotifier(uids.first),
                            videoCallBloc: videoCallBloc,
                            channel: widget.channel,
                            remoteUserImage: roomsCubit.remoteUserImage.value,
                            enableVoiceChat: widget.enableVoiceChat,
                          ),
                        ),
                        Positioned(
                          top: 20,
                          right: 20,
                          width: 120,
                          height: 160,
                          child: localVideo(
                            localJoinedNotifier: localJoinedNotifier,
                            videoCallBloc: videoCallBloc,
                            cameraOnNotifier: roomsCubit.cameraOnNotifier,
                            enableVoiceChat:
                                ValueNotifier(widget.enableVoiceChat),
                            userImageUrl: roomsCubit.userImageUrl,
                          ),
                        ),
                      ],
                    );
                  }

                  int crossAxisCount = 1;
                  if (totalUsers <= 2) {
                    crossAxisCount = 1;
                  } else if (totalUsers <= 4) {
                    crossAxisCount = 2;
                  } else if (totalUsers <= 9) {
                    crossAxisCount = 3;
                  } else {
                    crossAxisCount = 4;
                  }

                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    children: [
                      ...uids.map(
                        (uid) => remoteVideo(
                          remoteUidNotifier: ValueNotifier(uid),
                          videoCallBloc: videoCallBloc,
                          channel: widget.channel,
                          remoteUserImage: roomsCubit.remoteUserImage.value,
                          enableVoiceChat: widget.enableVoiceChat,
                        ),
                      ),
                      localVideo(
                        localJoinedNotifier: localJoinedNotifier,
                        videoCallBloc: videoCallBloc,
                        cameraOnNotifier: roomsCubit.cameraOnNotifier,
                        enableVoiceChat: ValueNotifier(widget.enableVoiceChat),
                        userImageUrl: roomsCubit.userImageUrl,
                      ),
                    ],
                  );
                },
              ),
              JoinRequestsPanel(
                roomName: widget.channelName,
                currentUserId: currentUserId,
              ),
              buildBottomControls(
                showChatPopupNotifier: showChatPopupNotifier,
                cameraOnNotifier: roomsCubit.cameraOnNotifier,
                micOnNotifier: roomsCubit.micOnNotifier,
                roomsCubit: roomsCubit,
                videocallbloc: videoCallBloc,
                context: context,
                channelName: widget.channelName,
                currentUserId: currentUserId,
                chatController: chatController,
              ),
              buildChatPopup(
                showChatPopupNotifier: showChatPopupNotifier,
                currentUser: currentUserId,
                chatController: chatController,
                roomsCubit: roomsCubit,
                channelName: widget.channelName,
                context: context,
              ),
              buildLatestMessagePreview(latestMsg: latestMsg),
            ],
          ),
        ),
      ),
    );
  }
}
