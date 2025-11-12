import 'package:agora_rtc_engine/agora_rtc_engine.dart';

abstract class VideoCallRepository {
  Future<RtcEngine> initAgora(String appId);
  Future<void> joinChannel(String token, String channelId, int uid);
  Future<void> leaveChannel();
  Future<void> toggleMic(bool enabled);
  Future<void> toggleCamera(bool enabled);
}
