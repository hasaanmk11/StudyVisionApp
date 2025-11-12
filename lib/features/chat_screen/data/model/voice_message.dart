class VoiceMessage {
  final String senderId;
  final String chatId;
  final String audioUrl;
  final DateTime time;

  VoiceMessage({
    required this.senderId,
    required this.chatId,
    required this.audioUrl,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'chatId': chatId,
      'audioUrl': audioUrl,
      'time': time.toIso8601String(),
    };
  }
}
