import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:app/features/room_call/domain/entities/call_entities.dart';

class AgoraRemoteDataSource {
  final RtcEngine _engine;
  final _callController = StreamController<CallEntity>.broadcast();

  AgoraRemoteDataSource(String appId) : _engine = createAgoraRtcEngine() {
    _engine.initialize(RtcEngineContext(appId: appId));

    _engine.registerEventHandler(RtcEngineEventHandler(
      onUserJoined: (connection, remoteUid, elapsed) {
        _callController.add(CallEntity(
          channelId: connection.channelId ?? "",
          remoteUid: remoteUid,
        ));
      },
      onUserOffline: (connection, remoteUid, reason) {
        _callController.add(CallEntity(
          channelId: connection.channelId ?? "",
          remoteUid: null,
        ));
      },
    ));
  }

  Stream<CallEntity> get onCallUpdated => _callController.stream;

  Future<void> startCall(String channelId) async {
    await _engine.enableVideo();
    await _engine.startPreview();
    await _engine.joinChannel(
      token: "YOUR_TOKEN", // TODO: inject dynamically
      channelId: channelId,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  Future<void> endCall(String channelId) async {
    await _engine.leaveChannel();
  }

  Future<void> muteAudio(bool mute) async {
    await _engine.muteLocalAudioStream(mute);
  }

  Future<void> switchCamera() async {
    await _engine.switchCamera();
  }
}
