import 'package:app/features/room_call/presentation/controllers/controlles.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CallControls extends StatelessWidget {
  CallController controller;
  CallControls({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.black54,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: controller.toggleMute,
            icon: Icon(controller.isMuted ? Icons.mic_off : Icons.mic,
                color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call_end, color: Colors.red, size: 32),
          ),
          IconButton(
            onPressed: controller.switchCamera,
            icon: const Icon(Icons.cameraswitch, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
