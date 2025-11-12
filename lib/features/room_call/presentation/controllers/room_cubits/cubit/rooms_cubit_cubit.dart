import 'dart:async';
import 'package:app/core/firebase/get_users_image.dart';
import 'package:app/core/firebase/get_current_user_image.dart';
import 'package:app/features/room_call/domain/entities/message.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_event.dart';
import 'package:app/features/room_call/presentation/video_call_bloc/bloc/bloc_bloc.dart';
import 'package:app/features/room_call/presentation/bloc/video_call_chat_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:share_plus/share_plus.dart';

part 'rooms_cubit_state.dart';

class RoomsCubitCubit extends Cubit<RoomsCubitState> {
  RoomsCubitCubit() : super(RoomsCubitInitial());

  final ValueNotifier<String?> remoteUserImage = ValueNotifier(null);
  final ValueNotifier<String?> userImageUrl = ValueNotifier(null);
  final ValueNotifier<bool> cameraOnNotifier = ValueNotifier(true);
  final ValueNotifier<bool> micOnNotifier = ValueNotifier(true);

  Future<void> getParticipantsWithImages(String channelName) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('rooms')
          .doc(channelName)
          .get();

      if (!doc.exists) {
        return;
      }

      final data = doc.data();
      if (data == null) {
        return;
      }

      final currentUserId = FirebaseAuth.instance.currentUser!.uid;
      final createdById = data['createdBy'];
      final participants = List<String>.from(data['participants'] ?? []);

      final otherUserId =
          createdById == currentUserId ? participants.first : createdById;

      if (otherUserId.isEmpty) {
        return;
      }

      final imageUrl = await GetUsersImage.getUserImage(otherUserId);

      remoteUserImage.value = imageUrl;
    } catch (e) {
      return;
    }
  }

  Future<void> loadUserImage() async {
    try {
      final imageUrl = await GetCurrentUserImage.getUserImage();
      userImageUrl.value = imageUrl;
    } catch (e) {
      return;
    }
  }

  void toggleCamera(VideCallBloc videoCallBloc) {
    final newValue = !cameraOnNotifier.value;
    cameraOnNotifier.value = newValue;
    videoCallBloc.add(ToggleCameraEvent(newValue));
  }

  void toggleMic(VideCallBloc videoCallBloc) {
    final newValue = !micOnNotifier.value;
    micOnNotifier.value = newValue;
    videoCallBloc.add(ToggleMicEvent(newValue));
  }

  void shareMeeting(String channel) {
    final String link =
        "Join my Study Meet: Room ID = $channel\n\nOpen the app → Join Room → Paste this code.";
    Share.share(link, subject: "Study Meet Invitation");
  }

  void sendMessage({
    required String? currentUserId,
    required String channelName,
    required TextEditingController chatController,
    required BuildContext context,
    String? emoji,
  }) {
    final msg = emoji ?? chatController.text.trim();
    if (msg.isNotEmpty && currentUserId != null) {
      context.read<VideoCallChatBloc>().add(
            SendMessageeEvemt(
              Message(
                id: channelName,
                senderId: currentUserId,
                text: msg,
                timestamp: DateTime.now(),
              ),
            ),
          );
      chatController.clear();
    }
  }
}
