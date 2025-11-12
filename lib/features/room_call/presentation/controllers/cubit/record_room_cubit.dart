import 'dart:io';

import 'package:app/core/constants/create_rooms_listerns.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:app/core/widgets/snack_bar.dart';
import 'package:bloc/bloc.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screen_recording/flutter_screen_recording.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:meta/meta.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';

part 'record_room_state.dart';

class RecordRoomCubit extends Cubit<RecordRoomState> {
  RecordRoomCubit() : super(RecordRoomInitial());

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  String? _audioPath;
  String? _videoPath;
  late Directory _tempDir;

  Future<void> startRecording(BuildContext context) async {
    try {
      await [
        Permission.microphone,
        Permission.storage,
        Permission.manageExternalStorage,
        Permission.mediaLibrary,
      ].request();

      const GlassSnackBar(message: "⏺️ Recording started...").show(context);

      CreateRoomsListerns.isRecordingStarted.value = true;

      _tempDir = await getTemporaryDirectory();
      _audioPath = "${_tempDir.path}/audio_record.aac";

      await _recorder.openRecorder();
      await _recorder.startRecorder(toFile: _audioPath);

      bool started =
          await FlutterScreenRecording.startRecordScreen("class_recording");
      if (!started) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Failed to start screen recording")),
        );
        await _recorder.stopRecorder();
        CreateRoomsListerns.isRecordingStarted.value = false;
        return;
      }

      debugPrint("🎬 Recording started successfully!");
    } catch (e) {
      debugPrint("❌ Error starting recording: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  Future<void> stopRecording(BuildContext context, String roomName) async {
    try {
      const GlassSnackBar(message: "⏹️ Stopping recording...").show(context);

      
      final String? videoPath = await FlutterScreenRecording.stopRecordScreen;

      final String? recordedAudio = await _recorder.stopRecorder();
      await _recorder.closeRecorder();

      if (videoPath == null || videoPath.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⚠️ No video file found")),
        );
        CreateRoomsListerns.isRecordingStarted.value = false;
        return;
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final outputPath = "${_tempDir.path}/final_class_$timestamp.mp4";

      final command =
          '-y -i "$videoPath" -i "$recordedAudio" -c:v copy -c:a aac -shortest "$outputPath"';
      await FFmpegKit.execute(command);

      if (!File(outputPath).existsSync()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Merge failed, no output found")),
        );
        CreateRoomsListerns.isRecordingStarted.value = false;
        return;
      }

      final cloudinary = CloudinaryPublic(
        'dlukfsq8y',
        'screen_record',
        cache: false,
      );

      final response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          outputPath,
          resourceType: CloudinaryResourceType.Video,
        ),
      );

      await FireStore.fireStore
          .collection("rooms")
          .doc(roomName)
          .update({"live_recorded_video": response.secureUrl});

      debugPrint("✅ Uploaded new video: ${response.secureUrl}");

      CreateRoomsListerns.isRecordingStarted.value = false;
    } catch (e) {
      debugPrint("❌ Error stopping recording: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
      CreateRoomsListerns.isRecordingStarted.value = false;
    }
  }
}
