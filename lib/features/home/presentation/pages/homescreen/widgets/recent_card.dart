import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

Widget recentActivityCard(
  Color cardColor,
  String name,
  String action,
  String room,
  String time,
  String image,
) {
  String formattedTime;
  try {
    final dateTime = DateTime.parse(time);
    formattedTime = DateFormat('hh:mm a').format(dateTime);
  } catch (e) {
    formattedTime = time;
  }

  bool isImage = room.endsWith('.jpg') ||
      room.endsWith('.jpeg') ||
      room.endsWith('.png') ||
      room.endsWith('.gif') ||
      (room.contains('cloudinary.com') && room.contains('/image/'));
  bool isAudio = room.endsWith('.mp3') ||
      room.endsWith('.aac') ||
      room.endsWith('.wav') ||
      room.contains('/audio/');
  bool isVideo = room.endsWith('.mp4') ||
      room.endsWith('.mov') ||
      room.contains('/video/');
  bool isFile = room.startsWith('http') && !isImage && !isAudio && !isVideo;

  String messagePreview = "";
  Widget? icon;

  if (isImage) {
    messagePreview = "📷 Image";
    icon = const Icon(Icons.image, color: Colors.blueAccent, size: 16);
  } else if (isAudio) {
    messagePreview = "🎤 Voice message";
    icon = const Icon(Icons.mic, color: Colors.greenAccent, size: 16);
  } else if (isVideo) {
    messagePreview = "🎥 Video";
    icon = const Icon(Icons.videocam, color: Colors.redAccent, size: 16);
  } else if (isFile) {
    messagePreview = "📎 File";
    icon = const Icon(Icons.attach_file, color: Colors.orangeAccent, size: 16);
  } else {
    messagePreview = room;
  }

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: cardColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(image),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  text: "$name ",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                  children: [
                    TextSpan(
                      text: "$action ",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade400,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) icon,
                  if (icon != null) const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      messagePreview,
                      style: GoogleFonts.poppins(
                        color: Colors.blueAccent,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          formattedTime,
          style: GoogleFonts.poppins(
            color: Colors.grey.shade400,
            fontSize: 11,
          ),
        ),
      ],
    ),
  );
}
