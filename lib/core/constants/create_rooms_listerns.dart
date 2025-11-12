import 'package:flutter/material.dart';

class CreateRoomsListerns {
  static final ValueNotifier<List<String>> selectedTags = ValueNotifier([]);
  static final ValueNotifier<String> privacy = ValueNotifier("Public");
  static final ValueNotifier<bool> allowPhotoShare = ValueNotifier(true);
  static final ValueNotifier<bool> enableVoiceChat = ValueNotifier(true);
  static final ValueNotifier<bool> enableDrawing = ValueNotifier(false);
  static final ValueNotifier<bool> enableVideoChat = ValueNotifier(false);
  static final ValueNotifier<String> startOption = ValueNotifier("Start Now");
  static final ValueNotifier<DateTime?> scheduledDateTime = ValueNotifier(null);
  static final ValueNotifier<int> selectedParticipants = ValueNotifier(5);
  static final ValueNotifier<String> imageNotifier = ValueNotifier("");
  static final ValueNotifier<dynamic> uploadedImageInCloud = ValueNotifier('');
  static final ValueNotifier<bool> isRecordingStarted = ValueNotifier(false);
}
