import 'package:app/features/explore/presentation/pages/ended_live_video.dart';
import 'package:app/features/join_room/presentation/pages/join_screen.dart';

import 'package:flutter/material.dart';

class GroupFooter extends StatelessWidget {
  final Map<String, dynamic> group;
  final bool isLive;
  final String roomName;
  final String liveStatus;

  const GroupFooter({
    super.key,
    required this.group,
    required this.isLive,
    required this.liveStatus,
    required this.roomName,
  });

  bool get hasRecordedVideo {
    final video = group['live_recorded_video'];
    return video != null && (video as String).isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final participants = (group["participants"] as List?)?.length ?? 0;
    final maxParticipants = group["maxParticipants"] ?? 0;
    final videoUrl = group['live_recorded_video'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.group, color: Colors.grey, size: 18),
            const SizedBox(width: 6),
            Text(
              "$participants/$maxParticipants Participants",
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              liveStatus,
              style: TextStyle(
                color: isLive ? Colors.green : Colors.redAccent,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 12),
            if (hasRecordedVideo)
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => EndedLiveVideo(videoUrl: videoUrl),
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Watch",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (isLive)
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => JoinRoomScreen(roomName: roomName),
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Join",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            if (!isLive && !hasRecordedVideo)
              ElevatedButton(
                onPressed: null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade700,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Not Available",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
