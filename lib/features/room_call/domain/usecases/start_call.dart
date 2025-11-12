import 'package:app/features/room_call/domain/repositories/call_repo.dart';

class StartCall {
  final CallRepository repo;
  StartCall(this.repo);
  Future<void> call(String channelId) => repo.startCall(channelId);
}

class EndCall {
  final CallRepository repo;
  EndCall(this.repo);
  Future<void> call(String channelId) => repo.endCall(channelId);
}

class MuteAudio {
  final CallRepository repo;
  MuteAudio(this.repo);
  Future<void> call(bool mute) => repo.muteAudio(mute);
}

class SwitchCamera {
  final CallRepository repo;
  SwitchCamera(this.repo);
  Future<void> call() => repo.switchCamera();
}
