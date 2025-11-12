import 'package:app/features/create_room/domain/entities/study_room_model.dart';

class RoomModel extends Room {
  RoomModel({
    required super.roomName,
    required super.description,
    required super.createdBy,
    required super.privacy,
    required super.allowPhotoShare,
    required super.enableVoiceChat,
    required super.enableDrawing,
    required super.enableVideoChat,
    required super.maxParticipants,
    required super.tags,
    required super.startOption,
    super.scheduledDateTime,
    required super.image,
    required super.isLive,
    required super.isNotificationRed
    
  });

  Map<String, dynamic> toMap() {
    return {
      'roomName': roomName,
      'description': description,
      'createdBy': createdBy,
      'privacy': privacy,
      'allowPhotoShare': allowPhotoShare,
      'enableVoiceChat': enableVoiceChat,
      'enableDrawing': enableDrawing,
      'enableVideoChat': enableVideoChat,
      'maxParticipants': maxParticipants,
      'tags': tags,
      'startOption': startOption,
      'scheduledDateTime': scheduledDateTime,
      'image': image,
      'participants': [],
      'joinRequests': [],
      'createdAt': DateTime.now(),
      "isLive":isLive,
      "isNotification": isNotificationRed,
    };
  }
}
