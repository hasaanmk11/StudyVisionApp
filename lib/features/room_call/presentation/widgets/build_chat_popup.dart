import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/room_call/presentation/bloc/video_call_chat_bloc.dart';
import 'package:app/features/room_call/presentation/controllers/room_cubits/cubit/rooms_cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Widget buildChatPopup({
  required ValueNotifier<bool> showChatPopupNotifier,
  required String? currentUser,
  required TextEditingController chatController,
  required RoomsCubitCubit roomsCubit,
  required String channelName,
  required BuildContext context,
}) {
  return ValueListenableBuilder<bool>(
    valueListenable: showChatPopupNotifier,
    builder: (_, show, __) {
      if (!show) return const SizedBox.shrink();
      return Positioned(
        bottom: 100,
        left: 20,
        right: 20,
        child: Card(
          color: AppColors.whiteColor.withValues(alpha: 0.2),
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SizedBox(
              height: 250,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Chat",
                          style: AppBaseTextStyle.customHeadlineStyle
                              .copyWith(fontSize: 10)),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.black54),
                        onPressed: () => showChatPopupNotifier.value = false,
                      ),
                    ],
                  ),
                  Expanded(
                    child: BlocBuilder<VideoCallChatBloc, VideoCallChatState>(
                      builder: (context, state) {
                        if (state is VideoCallChatLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is VideoCallChatLoaded) {
                          final messages = state.messages;
                          return ListView.builder(
                            reverse: true,
                            itemCount: messages.length,
                            itemBuilder: (context, index) {
                              final msg = messages[index];
                              return Align(
                                alignment: msg.senderId == currentUser
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: msg.senderId == currentUser
                                        ? Colors.blue
                                        : AppColors.appBarColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    msg.text,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
                            },
                          );
                        } else if (state is VideoCallChatError) {
                          return Center(child: Text(state.error));
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: chatController,
                          decoration: const InputDecoration(
                            hintText: "Type a message...",
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.blue),
                        onPressed: () => roomsCubit.sendMessage(
                          currentUserId: currentUser,
                          channelName: channelName,
                          chatController: chatController,
                          context: context,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
