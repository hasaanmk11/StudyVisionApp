import 'dart:io';
import 'package:app/features/chat_screen/data/model/voice_message.dart';
import 'package:app/features/chat_screen/data/services/cloudinary_service.dart';
import 'package:app/features/chat_screen/domain/repository/send_voice_message_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SendVoiceMessageRepoImpl implements SendVoiceMessageRepo {
  final CloudinaryService cloudinary;

  SendVoiceMessageRepoImpl(this.cloudinary);

  @override
  Future<void> sendVoiceMessage(VoiceMessage message) async {
    try {
      File file = File(message.audioUrl);

      // Validate file existence and size
      if (!file.existsSync() || file.lengthSync() == 0) {
        throw Exception("Audio file is empty or does not exist");
      }

      // Upload audio to Cloudinary
      final audioUrl = await cloudinary.uploadAudio(file);
      if (audioUrl == null) throw Exception("Failed to upload audio");

      // Save message in Firestore
      await FirebaseFirestore.instance
          .collection('chats')
          .doc(message.chatId)
          .collection('messages')
          .add({
        'senderId': message.senderId,
        'audioUrl': audioUrl,
        'type': 'voice',
        'time': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("Error in SendVoiceMessageRepoImpl: $e");
      throw Exception('Error sending voice message: $e');
    }
  }
}
