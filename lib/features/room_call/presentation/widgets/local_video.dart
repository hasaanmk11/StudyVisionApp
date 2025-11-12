import 'dart:ui';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';

Widget localVideo({
  required ValueNotifier<bool> localJoinedNotifier,
  required dynamic videoCallBloc,
  required ValueNotifier<bool> cameraOnNotifier,
  required ValueNotifier<bool> enableVoiceChat,
  required ValueNotifier<String?> userImageUrl,
}) {
  return ValueListenableBuilder<bool>(
    valueListenable: localJoinedNotifier,
    builder: (_, joined, __) {
      if (!joined) {
        return const Center(child: CircularProgressIndicator());
      }

      return ValueListenableBuilder<bool>(
        valueListenable: enableVoiceChat,
        builder: (_, isVoiceMode, __) {
          if (isVoiceMode) {
            return ValueListenableBuilder<String?>(
              valueListenable: userImageUrl,
              builder: (_, imageUrl, __) {
                if (imageUrl == null || imageUrl.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Stack(
                  fit: StackFit.expand,
                  children: [
                    
                    Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.black54,
                        child: const Icon(Icons.person,
                            color: Colors.white54, size: 60),
                      ),
                    ),

                    
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.3),
                      ),
                    ),

                    
                    Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(imageUrl),
                        onBackgroundImageError: (_, __) {},
                      ),
                    ),
                  ],
                );
              },
            );
          }

          return ValueListenableBuilder<bool>(
            valueListenable: cameraOnNotifier,
            builder: (_, cameraOn, __) {
              if (!cameraOn) {
                return const Center(
                  child: Icon(
                    Icons.videocam_off,
                    color: Colors.white70,
                    size: 50,
                  ),
                );
              }

              return AgoraVideoView(
                controller: VideoViewController(
                  rtcEngine: videoCallBloc.engine,
                  canvas: const VideoCanvas(uid: 0),
                ),
              );
            },
          );
        },
      );
    },
  );
}
