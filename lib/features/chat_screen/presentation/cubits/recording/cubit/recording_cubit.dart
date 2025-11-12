import 'dart:io';
import 'dart:developer';
import 'package:app/core/firebase/get_current_user_name.dart';
import 'package:app/core/firebase/get_user_image.dart';
import 'package:app/features/chat_screen/data/model/user_message_model.dart';
import 'package:app/features/chat_screen/data/services/cloudinary_service.dart';
import 'package:app/features/chat_screen/presentation/bloc/user_chat_bloc/bloc/user_chat_bloc_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:meta/meta.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

part 'recording_state.dart';

class RecordingCubit extends Cubit<RecordingState> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecorderReady = false;
  String? _audioPath;

  RecordingCubit() : super(RecordingInitial()) {
    initRecorder();
  }

  Future<void> initRecorder() async {
    try {
      final micStatus = await Permission.microphone.request();
      if (micStatus != PermissionStatus.granted) {
        emit(RecordingError("Microphone permission not granted"));
        return;
      }

      await _recorder.openRecorder();
      _isRecorderReady = true;
      emit(RecordingReady());
      log("🎤 Recorder initialized successfully");
    } catch (e, s) {
      log("Error initializing recorder: $e\n$s");
      emit(RecordingError("Failed to initialize recorder"));
    }
  }

  Future<void> startRecording() async {
    if (!_isRecorderReady) {
      log("⚠️ Recorder not ready");
      return;
    }

    try {
      final tempDir = await getTemporaryDirectory();
      _audioPath =
          '${tempDir.path}/voice_message_${DateTime.now().millisecondsSinceEpoch}.aac';

      await _recorder.startRecorder(toFile: _audioPath, codec: Codec.aacADTS);
      emit(RecordingInProgress());
      log("🎙️ Recording started");
    } catch (e, s) {
      log("Error starting recording: $e\n$s");
      emit(RecordingError("Failed to start recording"));
    }
  }

  Future<void> stopRecording({
    required String currentUserId,
    required String receiverId,
    required BuildContext context,
  }) async {
    if (!_isRecorderReady) {
      emit(RecordingError("Recorder not ready"));
      return;
    }

    try {
      await _recorder.stopRecorder();
      emit(RecordingStopped());
      log("🛑 Recording stopped");

      if (_audioPath == null) {
        emit(RecordingError("No audio file path found"));
        return;
      }

      final file = File(_audioPath!);
      if (!(await file.exists())) {
        emit(RecordingError("Recorded file not found"));
        return;
      }

      emit(RecordingUploading());
      log("⬆️ Uploading audio...");

      final url = await CloudinaryService().uploadAudio(file);
      if (url == null) {
        emit(RecordingError("Upload failed"));
        return;
      }

      final name = await GetCurrentUserName.getUserName() ?? "Unknown User";
      final image = await GetCurrentUserImage.getUserImage() ?? "";

      final newMessage = UserMessageModel(
        docId: '',
        message: url,
        time: DateTime.now(),
        like: 0,
        senderId: currentUserId,
        name: name,
        receiverId: receiverId,
        image: image,
        isRead: false,
      );

      context.read<UserChatBlocBloc>().add(
            UserChatBlocEvent(receiverId, newMessage),
          );

      emit(RecordingUploaded(url));
      log("✅ Audio uploaded successfully and message sent");
    } catch (e, s) {
      log("Error stopping or uploading recording: $e\n$s");
      emit(RecordingError("Recording process failed: $e"));
    }
  }

  @override
  Future<void> close() async {
    try {
      await _recorder.closeRecorder();
      log("🎧 Recorder closed");
    } catch (e) {
      log("Error closing recorder: $e");
    }
    return super.close();
  }
}
