import 'package:flutter/material.dart';

class ReadMoreText extends StatelessWidget {
  final String text;
  final bool isMe;

  const ReadMoreText({
    super.key,
    required this.text,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isExpanded = ValueNotifier(false);
    const int maxLength = 100; 

    return ValueListenableBuilder<bool>(
      valueListenable: isExpanded,
      builder: (context, expanded, _) {
        final bool showReadMore = text.length > maxLength;
        final String displayText = expanded || !showReadMore
            ? text
            : "${text.substring(0, maxLength)}...";

        return InkWell(
          onTap: showReadMore ? () => isExpanded.value = !expanded : null,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: displayText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),
                if (showReadMore)
                  TextSpan(
                    text: expanded ? " Read less" : " Read more",
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
            textAlign: isMe ? TextAlign.right : TextAlign.left,
          ),
        );
      },
    );
  }
}
