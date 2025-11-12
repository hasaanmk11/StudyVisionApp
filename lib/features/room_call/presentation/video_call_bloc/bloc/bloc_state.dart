abstract class VideoCallState {}

class VideoCallInitial extends VideoCallState {}

class VideoCallInitialized extends VideoCallState {}

class ChannelJoined extends VideoCallState {}

class RemoteUserJoined extends VideoCallState {
  final int uid;
  RemoteUserJoined(this.uid);
}

class RemoteUserLeft extends VideoCallState {}
