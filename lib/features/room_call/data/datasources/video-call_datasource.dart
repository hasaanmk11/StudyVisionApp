import 'dart:async';
import 'dart:developer';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:app/core/firebase/fire_store.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

import 'package:permission_handler/permission_handler.dart';

class VideoCallRemoteDataSource {
  BuildContext ctx;
  VideoCallRemoteDataSource(this.ctx);
  late final RtcEngine _engine;

  RtcEngine get engine => _engine;
  final _remoteUserController = StreamController<int?>.broadcast();
  Stream<int?> get remoteUserStream => _remoteUserController.stream;

  Future<void> initAgora(String appId) async {
    await [Permission.camera, Permission.microphone].request();

    _engine = createAgoraRtcEngine();
    await _engine.initialize(RtcEngineContext(appId: appId));

    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (connection, elapsed) {},
        onUserJoined: (connection, remoteUid, elapsed) {
          _remoteUserController.add(remoteUid);
        },
        onUserOffline: (connection, remoteUid, reason) {
          _remoteUserController.add(null);
        },
      ),
    );

    await _engine.enableVideo();
    await _engine.enableAudio();
    await _engine.startPreview();
  }

  Future<void> leaveChannel() async {
    try {
      await _engine.leaveChannel();
      await _engine.stopPreview();
    } catch (e) {}
  }

  Future<void> muteVideoCall(bool isMuted) async {
    await _engine.muteLocalVideoStream(isMuted);
  }

  Future<void> joinChannel({
    required String token,
    required String channelId,
    required int uid,
  }) async {
    await _engine.joinChannel(
      token: token,
      channelId: channelId,
      uid: 0,
      options: const ChannelMediaOptions(
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );
  }

  Future<void> deactivateUser({
    required String channelId,
  }) async {
    final String currentUserId = FirebaseAuth.instance.currentUser!.uid;
    final docRef = FireStore.fireStore.collection("rooms").doc(channelId);
    final snapshot = await docRef.get();

    if (!snapshot.exists) return;

    final data = snapshot.data()!;
    final roomCreatorId = data['createdBy'] as String;

    if (roomCreatorId == currentUserId) {
      await docRef.update({"isLive": false});
      print("✅ Room is now marked as not live");
    }
  }

  Future<void> toggleMic(bool enabled) async {
    await _engine.muteLocalAudioStream(!enabled);
  }

  Future<void> toggleCamera(bool enabled) async {
    await _engine.muteLocalVideoStream(!enabled);
  }
}
