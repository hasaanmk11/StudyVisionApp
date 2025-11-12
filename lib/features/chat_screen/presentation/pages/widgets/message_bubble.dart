import 'package:app/core/constants/app_colors.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/presentation/cubits/cubit/message_cubit.dart';
import 'package:app/features/chat_screen/presentation/pages/widgets/audio_message_widget.dart';
import 'package:app/features/chat_screen/presentation/pages/widgets/image_message_widget.dart';
import 'package:app/features/chat_screen/presentation/pages/widgets/read_more_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final UserMessageModel message;
  final bool isMe;
  final String currentUserId;
  final Function(String) editingDocIdCallback;
  final TextEditingController messageController;
  final String name;

  final ValueNotifier<bool> _showOptions = ValueNotifier(false);

  MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
    required this.currentUserId,
    required this.editingDocIdCallback,
    required this.messageController,
    required this.name,
  });

  bool get isTextMessage => !message.message.startsWith('http');
  bool get isAudioMessage =>
      message.message.startsWith('http') && message.message.endsWith('.aac');
  bool get isImageMessage =>
      message.message.startsWith('http') && !message.message.endsWith('.aac');

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            isMe ? "You" : name,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onLongPress: isMe
                ? () {
                    _showOptions.value = !_showOptions.value;
                    Future.delayed(const Duration(seconds: 3), () {
                      _showOptions.value = false;
                    });
                  }
                : null,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  padding: const EdgeInsets.all(12),
                  constraints: const BoxConstraints(maxWidth: 280),
                  decoration: BoxDecoration(
                    color: isMe
                        ? AppColors.whiteColor.withValues(alpha: 0.2)
                        : const Color(0xFF5A4FF3),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: isMe
                          ? const Radius.circular(16)
                          : const Radius.circular(0),
                      bottomRight: isMe
                          ? const Radius.circular(0)
                          : const Radius.circular(16),
                    ),
                  ),
                  child: isAudioMessage
                      ? AudioMessageWidget(audioUrl: message.message)
                      : isImageMessage
                          ? ImageMessageWidget(imageUrl: message.message)
                          : ReadMoreText(text: message.message, isMe: isMe),
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: _showOptions,
                  builder: (context, visible, _) {
                    return AnimatedOpacity(
                      opacity: visible ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: AnimatedScale(
                        scale: visible ? 1 : 0.8,
                        duration: const Duration(milliseconds: 200),
                        child: visible
                            ? Positioned(
                                top: -40,
                                right: isMe ? 0 : null,
                                left: isMe ? null : 0,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.9),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (isTextMessage)
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.white, size: 18),
                                          onPressed: () {
                                            messageController.text =
                                                message.message;
                                            editingDocIdCallback(
                                                message.docId ?? '');
                                            _showOptions.value = false;
                                          },
                                        ),
                                      IconButton(
                                        icon: const Icon(Icons.delete,
                                            color: Colors.red, size: 18),
                                        onPressed: () {
                                          context
                                              .read<MessageCubit>()
                                              .deleteMessage(message.receiverId,
                                                  message.docId!);
                                          _showOptions.value = false;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, right: 4, left: 4),
            child: Row(
              mainAxisAlignment:
                  isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                Text(
                  DateFormat('hh:mm a').format(message.time),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
