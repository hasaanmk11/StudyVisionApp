import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/constants/size.dart';
import 'package:app/features/chat_bot/presentation/pages/chat_bot.dart';
import 'package:app/features/room_call/presentation/controllers/room_cubits/cubit/rooms_cubit_cubit.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_event.dart';
import 'package:app/features/room_call/presentation/widgets/record_room_widgets.dart';
import 'package:flutter/material.dart';

Widget buildBottomControls({
  required ValueNotifier<bool> showChatPopupNotifier,
  required ValueNotifier<bool> cameraOnNotifier,
  required ValueNotifier<bool> micOnNotifier,
  required videocallbloc,
  required RoomsCubitCubit roomsCubit,
  required BuildContext context,
  required String channelName,
  required String? currentUserId,
  required TextEditingController chatController,
}) {
  final ValueNotifier<bool> showEmojis = ValueNotifier(false);

  return Align(
    alignment: Alignment.bottomCenter,
    child: Container(
      color: AppColors.mainScreensColor.withAlpha(24),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRect(
            child: ValueListenableBuilder<bool>(
              valueListenable: showEmojis,
              builder: (context, visible, _) {
                return AnimatedAlign(
                  alignment: Alignment.center,
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOutCubic,
                  heightFactor: visible ? 1 : 0,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: visible ? 1 : 0,
                    curve: Curves.easeInOut,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          emojiButton(
                              () => roomsCubit.sendMessage(
                                    currentUserId: currentUserId,
                                    channelName: channelName,
                                    chatController: chatController,
                                    context: context,
                                    emoji: "😊",
                                  ),
                              "😊"),
                          emojiButton(
                              () => roomsCubit.sendMessage(
                                    currentUserId: currentUserId,
                                    channelName: channelName,
                                    chatController: chatController,
                                    context: context,
                                    emoji: "❤️",
                                  ),
                              "❤️"),
                          emojiButton(
                              () => roomsCubit.sendMessage(
                                    currentUserId: currentUserId,
                                    channelName: channelName,
                                    chatController: chatController,
                                    context: context,
                                    emoji: "😂",
                                  ),
                              "😂"),
                          emojiButton(
                              () => roomsCubit.sendMessage(
                                    currentUserId: currentUserId,
                                    channelName: channelName,
                                    chatController: chatController,
                                    context: context,
                                    emoji: "👎",
                                  ),
                              "👎"),
                          emojiButton(
                              () => roomsCubit.sendMessage(
                                    currentUserId: currentUserId,
                                    channelName: channelName,
                                    chatController: chatController,
                                    context: context,
                                    emoji: "👍",
                                  ),
                              "👍"),
                          RecordRoomWidget(roomName: channelName),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          AppSize.h6,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: () => showChatPopupNotifier.value = true,
                child: Text("Chat",
                    style: AppBaseTextStyle.customHeadlineStyle
                        .copyWith(fontSize: 12)),
              ),
              InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => ChatBotScreen()),
                ),
                child: Text("AI",
                    style: AppBaseTextStyle.customHeadlineStyle
                        .copyWith(fontSize: 12)),
              ),
              InkWell(
                onTap: () => showEmojis.value = !showEmojis.value,
                child: Text(
                  "More",
                  style: AppBaseTextStyle.customHeadlineStyle
                      .copyWith(fontSize: 12),
                ),
              ),
            ],
          ),
          AppSize.h16,
          const Divider(color: Colors.white54),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ValueListenableBuilder<bool>(
                valueListenable: micOnNotifier,
                builder: (_, micOn, __) {
                  return RawMaterialButton(
                    onPressed: () => roomsCubit.toggleMic(videocallbloc),
                    shape: const CircleBorder(),
                    fillColor: micOn ? Colors.white : Colors.red,
                    padding: const EdgeInsets.all(12),
                    child: Icon(micOn ? Icons.mic : Icons.mic_off,
                        color: micOn ? Colors.blue : Colors.white),
                  );
                },
              ),
              RawMaterialButton(
                onPressed: () {
                  videocallbloc.add(LeaveChannelEvent());
                  videocallbloc.add(DeactivateUser(channelName));
                  Navigator.of(context).pop();
                },
                shape: const CircleBorder(),
                fillColor: Colors.red,
                padding: const EdgeInsets.all(16),
                child: const Icon(Icons.call_end, color: Colors.white),
              ),
              ValueListenableBuilder<bool>(
                valueListenable: cameraOnNotifier,
                builder: (_, cameraOn, __) {
                  return RawMaterialButton(
                    onPressed: () => roomsCubit.toggleCamera(videocallbloc),
                    shape: const CircleBorder(),
                    fillColor: cameraOn ? Colors.white : Colors.red,
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      cameraOn ? Icons.videocam : Icons.videocam_off,
                      color: cameraOn ? Colors.blue : Colors.white,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget emojiButton(VoidCallback onTap, String emoji) {
  return InkWell(
    onTap: onTap,
    child: Text(emoji, style: const TextStyle(fontSize: 24)),
  );
}
