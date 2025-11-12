import 'package:app/features/room_call/domain/entities/call_entities.dart';

abstract class CallRepository {
  Future<void> startCall(String channelId);
  Future<void> endCall(String channelId);
  Future<void> muteAudio(bool mute);
  Future<void> switchCamera();
  Stream<CallEntity> get onCallUpdated;
}
