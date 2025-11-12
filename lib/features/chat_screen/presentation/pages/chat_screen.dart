import 'package:app/core/constants/app_base_text_style.dart';
import 'package:app/core/constants/app_colors.dart';

import 'package:app/features/chat_screen/presentation/bloc/bloc/user_chat_bloc.dart';
import 'package:app/features/chat_screen/presentation/cubits/last_message_cubit/cubit/last_message_cubit.dart';

import 'package:app/features/chat_screen/presentation/pages/chatting_screen.dart';
import 'package:app/features/home/presentation/pages/homescreen/blocs/recent_activity_bloc/bloc/recent_activity_bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    super.initState();
    context.read<UserChatBloc>().add(UserChatEvent(''));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor.withValues(alpha: 0.9),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.commenGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text("Chats", style: AppBaseTextStyle.customHeadlineStyle),
                  const SizedBox(height: 16),
                  TextField(
                    onChanged: (value) {
                      context.read<UserChatBloc>().add(UserChatEvent(value));
                    },
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Search users...",
                      hintStyle: const TextStyle(color: Colors.white70),
                      prefixIcon:
                          const Icon(Icons.search, color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.15),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<UserChatBloc, UserChatState>(
              builder: (context, state) {
                if (state is UserChatError) {
                  return Center(
                    child: Text(
                      "Error: ${state.message}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                final data = state.userModel;

                if (data.isEmpty) {
                  return const Center(
                    child: Text(
                      "No users found",
                      style: TextStyle(color: Colors.black54),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final user = data[index];

                    context
                        .read<LastMessageCubit>()
                        .getLastUserMessage(user.id);
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => ChattingScreen(
                              index: index,
                              name: user.name,
                              id: user.id,
                              image: user.imageUrl,
                              lastSeen: user.lastseen!,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: Stack(
                            children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundImage: NetworkImage(user.imageUrl),
                              ),
                              if (user.isOnline)
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          title: Text(
                            user.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          subtitle: BlocBuilder<RecentActivityBloc,
                              RecentActivityState>(
                            builder: (context, recentState) {
                              if (recentState is RecentMessagesLoaded &&
                                  recentState.messages.isNotEmpty) {
                                final userMessages = recentState.messages
                                    .where((msg) =>
                                        msg.senderId == user.id ||
                                        msg.receiverId == user.id)
                                    .toList();

                                if (userMessages.isNotEmpty) {
                                  userMessages
                                      .sort((a, b) => b.time.compareTo(a.time));
                                  final msg = userMessages.first;

                                  return Text(
                                    getMessagePreview(msg.message),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: msg.isRead
                                          ? Colors.grey
                                          : Colors.green,
                                    ),
                                  );
                                }
                              }

                              return BlocBuilder<LastMessageCubit,
                                  LastMessageState>(
                                builder: (context, lastState) {
                                  if (lastState is LastMessageLoaded) {
                                    final message =
                                        lastState.messages[user.id] ?? "";
                                    if (message.isNotEmpty) {
                                      return Text(
                                        getMessagePreview(message),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            const TextStyle(color: Colors.grey),
                                      );
                                    }
                                  }
                                  return const Text(
                                    "No message",
                                    style: TextStyle(color: Colors.grey),
                                  );
                                },
                              );
                            },
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                user.isOnline
                                    ? "Online"
                                    : (user.lastseen != null
                                        ? _formatLastSeen(user.lastseen!)
                                        : ""),
                                style: TextStyle(
                                  color: user.isOnline
                                      ? Colors.green
                                      : Colors.grey,
                                  fontSize: 12,
                                  fontWeight: user.isOnline
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              const SizedBox(height: 5),
                              BlocBuilder<RecentActivityBloc,
                                  RecentActivityState>(
                                builder: (context, state) {
                                  if (state is RecentMessagesLoaded) {
                                    final unreadMessages = state.messages
                                        .where(
                                          (msg) =>
                                              msg.senderId == user.id &&
                                              msg.isRead == false,
                                        )
                                        .toList();
                                    if (unreadMessages.isNotEmpty) {
                                      return Container(
                                        width: 18,
                                        height: 18,
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          unreadMessages.length.toString(),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatLastSeen(String isoString) {
    try {
      final date = DateTime.parse(isoString).toLocal();
      final now = DateTime.now();

      final difference = now.difference(date);
      final formatter = DateFormat('hh:mm a');

      if (difference.inDays == 0) {
        return formatter.format(date);
      } else if (difference.inDays == 1) {
        return "Yesterday";
      } else {
        return DateFormat('dd/MM/yyyy').format(date);
      }
    } catch (e) {
      return "";
    }
  }

  String getMessagePreview(String message) {
    final lowerMsg = message.toLowerCase();

    if (lowerMsg.endsWith('.jpg') ||
        lowerMsg.endsWith('.jpeg') ||
        lowerMsg.endsWith('.png') ||
        lowerMsg.endsWith('.gif') ||
        lowerMsg.contains('image/upload')) {
      return "📷 Image";
    }

    if (lowerMsg.endsWith('.aac') ||
        lowerMsg.endsWith('.mp3') ||
        lowerMsg.endsWith('.wav') ||
        lowerMsg.contains('audio/upload')) {
      return "🎤 Audio";
    }

    return message.trim().isEmpty ? "(No message)" : message;
  }
}
