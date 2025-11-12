import 'package:app/core/constants/size.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/firebase/get_current_user_name.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/presentation/bloc/bloc/user_chat_bloc.dart';
import 'package:app/features/chat_screen/presentation/bloc/get_message_bloc/bloc/get_message_bloc.dart';
import 'package:app/features/chat_screen/presentation/bloc/user_chat_bloc/bloc/user_chat_bloc_bloc.dart';
import 'package:app/features/chat_screen/presentation/cubits/cubit/message_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/last_message_cubit/cubit/last_message_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/recording/cubit/recording_cubit.dart';
import 'package:app/features/chat_screen/presentation/cubits/show_date/cubit/show_date_cubit.dart';
import 'package:app/features/chat_screen/presentation/pages/widgets/date_header.dart';
import 'package:app/features/chat_screen/presentation/pages/widgets/message_bubble.dart';
import 'package:app/features/chat_screen/presentation/pages/widgets/message_input.dart';
import 'package:app/features/home/presentation/pages/profilescreen/cubits/get_bg_image/cubit/get_chat_bg_cubit_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:intl/intl.dart';

class ChattingScreen extends StatefulWidget {
  final String id;
  final String name;
  final int index;
  final String image;
  final String lastSeen;

  const ChattingScreen({
    super.key,
    required this.id,
    required this.name,
    required this.index,
    required this.image,
    required this.lastSeen,
  });

  @override
  State<ChattingScreen> createState() => _ChattingScreenState();
}

class _ChattingScreenState extends State<ChattingScreen> {
  final TextEditingController _messageController = TextEditingController();
  final currentUserId = FirebaseAuth.instance.currentUser!.uid;

  final myMessagesNotifier = ValueNotifier<List<UserMessageModel>>([]);
  final otherMessagesNotifier = ValueNotifier<List<UserMessageModel>>([]);

  final ScrollController _scrollController = ScrollController();

  String? editingDocId;
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();

  @override
  void initState() {
    super.initState();
    context.read<RecordingCubit>().initRecorder();

    context.read<GetMessageBloc>().stream.listen((state) {
      if (state is GetMessageStateSeparate) {
        myMessagesNotifier.value = state.myMessages;
        otherMessagesNotifier.value = state.otherMessages;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
      }
    });

    context
        .read<GetMessageBloc>()
        .add(GetMessageEvent(widget.id, currentUserId));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GetChatBgCubitCubit>().getChatBackground();
      markMessagesAsRead();
    });
  }

  Future<void> markMessagesAsRead() async {
    try {
      final userMessageRef = FireStore.fireStore
          .collection("users")
          .doc(currentUserId)
          .collection("message")
          .doc(widget.id)
          .collection("chats");

      final snapshot = await userMessageRef
          .where("receiverId", isEqualTo: currentUserId)
          .where("isRead", isEqualTo: false)
          .get();

      for (var doc in snapshot.docs) {
        await doc.reference.update({"isRead": true});
      }
    } catch (e) {
      debugPrint("Error marking messages as read: $e");
    }
  }

  void sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    final name = await GetCurrentUserName.getUserName();

    if (editingDocId != null) {
      context
          .read<MessageCubit>()
          .updateMessage(widget.id, editingDocId!, text);
      editingDocId = null;
    } else {
      final newMessage = UserMessageModel(
        docId: '',
        message: text,
        time: DateTime.now(),
        like: 0,
        senderId: currentUserId,
        receiverId: widget.id,
        name: name!,
        isRead: false,
        image: widget.image,
      );
      context
          .read<UserChatBlocBloc>()
          .add(UserChatBlocEvent(widget.id, newMessage));
    }

    _messageController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    _messageController.dispose();
    _scrollController.dispose();
    print("diesposed");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2B1D5C),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(widget.image),
            ),
            const SizedBox(width: 10),
            BlocBuilder<LastMessageCubit, LastMessageState>(
              builder: (context, state) {
                return BlocBuilder<UserChatBloc, UserChatState>(
                  builder: (context, state) {
                    final user = state.userModel[widget.index].isOnline;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.name,
                            style: const TextStyle(color: Colors.white)),
                        user
                            ? const Text(
                                "Online",
                                style: TextStyle(
                                    fontSize: 12, color: Colors.greenAccent),
                              )
                            : Row(
                                children: [
                                  const Text("Offline",
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.grey)),
                                  AppSize.w10,
                                  Text(formatLastSeen(widget.lastSeen),
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
      body: BlocBuilder<GetChatBgCubitCubit, GetChatBgCubitState>(
        builder: (context, bgState) {
          String? bgImage;

          if (bgState is GetChatBgLoaded) {
            bgImage = bgState.imageUrl;
          }

          return Container(
            decoration: BoxDecoration(
              image: bgImage != null
                  ? DecorationImage(
                      image: NetworkImage(bgImage),
                      fit: BoxFit.cover,
                    )
                  : null,
              color: bgImage == null ? const Color(0xFF2B1D5C) : null,
            ),
            child: Column(
              children: [
                Expanded(
                  child: ValueListenableBuilder<List<UserMessageModel>>(
                    valueListenable: myMessagesNotifier,
                    builder: (context, mynewMessages, _) {
                      return ValueListenableBuilder<List<UserMessageModel>>(
                        valueListenable: otherMessagesNotifier,
                        builder: (context, othernewMessages, _) {
                          final allMessages = [
                            ...mynewMessages,
                            ...othernewMessages
                          ];
                          allMessages.sort((a, b) => a.time.compareTo(b.time));

                          if (allMessages.isEmpty) {
                            return const Center(
                              child: Text(
                                "No messages yet",
                                style: TextStyle(color: Colors.white70),
                              ),
                            );
                          }

                          return ListView.builder(
                            controller: _scrollController,
                            padding: const EdgeInsets.all(16),
                            itemCount: allMessages.length,
                            itemBuilder: (context, index) {
                              final newMessage = allMessages[index];
                              final isMe = newMessage.senderId == currentUserId;

                              final showDateHeader = ShowDateCubit()
                                  .shouldShowDateHeader(allMessages, index);
                              final dateLabel =
                                  ShowDateCubit().getDateLabel(newMessage.time);

                              return Column(
                                children: [
                                  if (showDateHeader)
                                    DateHeader(dateLabel: dateLabel),
                                  MessageBubble(
                                    name: widget.name,
                                    message: newMessage,
                                    isMe: isMe,
                                    currentUserId: currentUserId,
                                    editingDocIdCallback: (id) =>
                                        editingDocId = id,
                                    messageController: _messageController,
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                BlocBuilder<RecordingCubit, RecordingState>(
                  builder: (context, state) {
                    if (state is RecordingInProgress) {
                      return const Text(
                        "Recording...",
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 17),
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),
                MessageInput(
                  messageController: _messageController,
                  currentUserId: currentUserId,
                  receiverId: widget.id,
                  sendMessage: sendMessage,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

String formatLastSeen(String isoString) {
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
