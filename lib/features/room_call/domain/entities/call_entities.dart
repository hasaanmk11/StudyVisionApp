class CallEntity {
  final String channelId;
  final int? remoteUid;
  final bool isMuted;

  const CallEntity({
    required this.channelId,
    this.remoteUid,
    this.isMuted = false,
  });

  CallEntity copyWith({
    String? channelId,
    int? remoteUid,
    bool? isMuted,
  }) {
    return CallEntity(
      channelId: channelId ?? this.channelId,
      remoteUid: remoteUid ?? this.remoteUid,
      isMuted: isMuted ?? this.isMuted,
    );
  }
}
