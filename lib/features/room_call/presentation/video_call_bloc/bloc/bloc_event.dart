abstract class VideoCallEvent {}

class InitAgoraEvent extends VideoCallEvent {
  final String appId;
  InitAgoraEvent(this.appId);
}

class JoinChannelEvent extends VideoCallEvent {
  final String token;
  final String channel;
  final int uid;
  JoinChannelEvent(this.token, this.channel, this.uid);
}

class LeaveChannelEvent extends VideoCallEvent {}
class DeactivateUser extends VideoCallEvent {
  final String channeId;
  DeactivateUser(this.channeId);
}

class RemoteUserJoinedEvent extends VideoCallEvent {
  final int uid;
  RemoteUserJoinedEvent(this.uid);
}

class RemoteUserLeftEvent extends VideoCallEvent {}

class ToggleCameraEvent extends VideoCallEvent {
  final bool enabled;
  ToggleCameraEvent(this.enabled);
}

class ToggleMicEvent extends VideoCallEvent {
  final bool enabled;
  ToggleMicEvent(this.enabled);
}

class MututeVideoCall extends VideoCallEvent{
  final bool isMuted;
  MututeVideoCall(this.isMuted);

}

