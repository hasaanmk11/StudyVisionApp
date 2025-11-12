import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:app/core/constants/app_colors.dart';
import 'package:app/core/widgets/app_bar.dart';
import 'package:app/features/chat_bot/presentation/bloc/chat_bot_bloc.dart';
import 'package:app/features/chat_bot/presentation/bloc/chat_bot_event.dart';
import 'package:app/features/chat_bot/presentation/bloc/chat_bot_state.dart';
import '../../domain/entities/message.dart';

class ChatBotScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  final ValueNotifier<File?> selectedImage = ValueNotifier(null);
  final ValueNotifier<String> imageDescription = ValueNotifier('');

  ChatBotScreen({super.key});

  Future<void> _pickImage(BuildContext context) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    selectedImage.value = File(image.path);
    imageDescription.value = '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBgColor,
      appBar: buildAppBar(context, "Chat Bot"),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                List<Message> messages = [];
                bool isLoading = false;

                if (state is ChatInitial) messages = state.messages;
                if (state is ChatLoading) {
                  messages = state.messages;
                  isLoading = true;
                }
                if (state is ChatSuccess) messages = state.messages;
                if (state is ChatError) messages = state.messages;

                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: isLoading ? messages.length + 1 : messages.length,
                  itemBuilder: (context, index) {
                    if (isLoading && index == messages.length) {
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Shimmer.fromColors(
                          baseColor:
                              AppColors.whiteColor.withValues(alpha: 0.2),
                          highlightColor: Colors.grey.shade500,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.all(12),
                            width: 200,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade800,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      );
                    }

                    final message = messages[index];

                    return Align(
                      alignment: message.isUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: message.isUser
                              ? AppColors.grey.withValues(alpha: 0.2)
                              : Colors.blue.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (message.image != null)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  message.image!,
                                  width: 200,
                                  height: 200,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            if (message.text != null &&
                                message.text!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  message.text!,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          ValueListenableBuilder<File?>(
            valueListenable: selectedImage,
            builder: (context, img, _) {
              if (img == null) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        img,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: GestureDetector(
                        onTap: () {
                          selectedImage.value = null;
                          imageDescription.value = '';
                        },
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.red,
                          child:
                              Icon(Icons.close, size: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: ValueListenableBuilder<File?>(
                    valueListenable: selectedImage,
                    builder: (context, img, _) {
                      return TextField(
                        maxLines: null,
                        controller: controller,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: img != null
                              ? "Describe your image..."
                              : "Ask anything...",
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          filled: true,
                          fillColor: Colors.white.withValues(alpha: 0.1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (value) {
                          if (img != null) {
                            imageDescription.value = value;
                          }
                        },
                        onSubmitted: (_) {
                          if (controller.text.trim().isEmpty && img == null) {
                            return;
                          }

                          if (img != null) {
                            context.read<ChatBloc>().add(SendImageEvent(
                                  img,
                                  imageDescription.value.isEmpty
                                      ? null
                                      : imageDescription.value,
                                ));
                            selectedImage.value = null;
                            imageDescription.value = '';
                            controller.clear();
                          } else {
                            context
                                .read<ChatBloc>()
                                .add(SendMessageEvent(controller.text));
                            controller.clear();
                          }
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    icon: const Icon(Icons.image, color: Colors.white),
                    onPressed: () => _pickImage(context),
                  ),
                ),
                const SizedBox(width: 10),
                const SizedBox(width: 10),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (selectedImage.value != null) {
                        context.read<ChatBloc>().add(SendImageEvent(
                              selectedImage.value!,
                              imageDescription.value.isEmpty
                                  ? null
                                  : imageDescription.value,
                            ));
                        selectedImage.value = null;
                        imageDescription.value = '';
                        controller.clear();
                      } else if (controller.text.trim().isNotEmpty) {
                        context
                            .read<ChatBloc>()
                            .add(SendMessageEvent(controller.text));
                        controller.clear();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
