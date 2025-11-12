import 'dart:developer';

import 'package:app/features/explore/presentation/pages/widgets/gouops_details.dart';
import 'package:app/features/explore/presentation/pages/widgets/goups_footer.dart';
import 'package:app/features/explore/presentation/pages/widgets/group_image.dart';
import 'package:flutter/material.dart';

class GroupCard extends StatelessWidget {
  final Map<String, dynamic> group;
  const GroupCard({required this.group});

  @override
  Widget build(BuildContext context) {
    final imagePath = group["image"] ?? "";
    log(imagePath);
    final bool isLive = group["isLive"] == true;
    final String liveStatus = isLive ? "Live" : "Live Ended";

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GroupImage(imagePath: imagePath, name: group["roomName"] ?? "S"),
            const SizedBox(height: 12),
            GroupDetails(group: group),
            const SizedBox(height: 12),
            GroupFooter(
              group: group,
              isLive: isLive,
              liveStatus: liveStatus,
              roomName: group["roomName"] ?? "S",
            ),
          ],
        ),
      ),
    );
  }
}
