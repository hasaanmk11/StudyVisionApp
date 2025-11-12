import 'dart:ui';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';

Widget remoteVideo({
  required ValueNotifier<int?> remoteUidNotifier,
  required dynamic videoCallBloc,
  required String channel,
  required bool enableVoiceChat,
  String? remoteUserImage,
}) {
  return ValueListenableBuilder<int?>(
    valueListenable: remoteUidNotifier,
    builder: (_, uid, __) {
      if (uid != null) {
        if (enableVoiceChat) {
          return Stack(
            fit: StackFit.expand,
            children: [
              if (remoteUserImage != null && remoteUserImage.isNotEmpty)
                ClipRect(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        remoteUserImage,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(color: Colors.black54),
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(
                              child: CircularProgressIndicator());
                        },
                      ),
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.3),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(color: Colors.black54),
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    image: DecorationImage(
                      image: remoteUserImage != null
                          ? NetworkImage(remoteUserImage)
                          : const AssetImage('assets/default_user.png')
                              as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return AgoraVideoView(
          controller: VideoViewController.remote(
            rtcEngine: videoCallBloc.engine,
            connection: RtcConnection(channelId: channel),
            canvas: VideoCanvas(uid: uid),
          ),
        );
      }

      return const Center(
        child: Text(
          "Waiting for remote user...",
          style: TextStyle(color: Colors.white),
        ),
      );
    },
  );
}
