import 'dart:developer';

import 'package:app/features/chat_screen/presentation/cubits/pick_images/cubit/pick_image_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/pick_images/cubit/pick_image_state.dart';
import 'package:app/features/chat_screen/presentation/cubits/recording/cubit/recording_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessageInput extends StatelessWidget {
  final TextEditingController messageController;
  final String currentUserId;
  final String receiverId;
  final VoidCallback sendMessage;

  const MessageInput({
    required this.messageController,
    required this.currentUserId,
    required this.receiverId,
    required this.sendMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          BlocBuilder<PickImageCubit, PickImageState>(
            builder: (context, state) {
              if (state is PickImagePreview) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.file(
                          state.imageFile,
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: () => context
                              .read<PickImageCubit>()
                              .emit(PickImageInitial()),
                          child: const CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.black54,
                            child: Icon(Icons.close,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  maxLines: 2,
                  controller: messageController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Type a message...",
                    hintStyle: const TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: const Color(0xFF2B2B40),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: GestureDetector(
                      onTap: () => context.read<PickImageCubit>().pickImage(),
                      child: const Icon(Icons.image, color: Colors.grey),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onLongPressStart: (_) {
                  log("presed..");
                  context.read<RecordingCubit>().startRecording();
                },
                onLongPressEnd: (_) =>
                    context.read<RecordingCubit>().stopRecording(
                          currentUserId: currentUserId,
                          receiverId: receiverId,
                          context: context,
                        ),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF5A4FF3),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(10),
                  child: const Icon(Icons.mic, color: Colors.white, size: 22),
                ),
              ),
              const SizedBox(width: 8),
              BlocBuilder<PickImageCubit, PickImageState>(
                builder: (context, state) {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF5A4FF3),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(10),
                    child: InkWell(
                      onTap: () {
                        if (state is PickImagePreview) {
                          context.read<PickImageCubit>().sendSelectedImage(
                              currentUserId, receiverId, context);
                        } else {
                          sendMessage();
                        }
                      },
                      child:
                          const Icon(Icons.send, color: Colors.white, size: 20),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
