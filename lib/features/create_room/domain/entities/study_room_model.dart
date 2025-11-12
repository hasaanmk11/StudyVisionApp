class Room {
  final String roomName;
  final String description;
  final String createdBy;
  final String privacy;
  final bool allowPhotoShare;
  final bool enableVoiceChat;
  final bool enableDrawing;
  final bool enableVideoChat;
  final int maxParticipants;
  final List<String> tags;
  final String startOption;
  final DateTime? scheduledDateTime;
  final String image;
  final bool isLive;
  final bool isNotificationRed;

  Room(
      {required this.roomName,
      required this.description,
      required this.createdBy,
      required this.privacy,
      required this.allowPhotoShare,
      required this.enableVoiceChat,
      required this.enableDrawing,
      required this.enableVideoChat,
      required this.maxParticipants,
      required this.tags,
      required this.startOption,
      this.scheduledDateTime,
      required this.image,
      required this.isNotificationRed,
      required this.isLive});
}
