import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isSender;
  final DateTime time;
  final String senderImageUrl;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isSender,
    required this.time,
    required this.senderImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final bubbleColor = isSender
        ? Theme.of(context).primaryColor.withOpacity(0.9)
        : Colors.grey[200];
    final textColor = isSender ? Colors.white : Colors.black87;
    final timeColor = isSender ? Colors.white70 : Colors.grey[600];

    final timeText = DateFormat('hh:mm a', 'ar').format(time);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment:
        isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isSender)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CircleAvatar(
                radius: 16,
                backgroundImage: senderImageUrl.startsWith('http')
                    ? NetworkImage(senderImageUrl)
                    : AssetImage(senderImageUrl) as ImageProvider,
              ),
            ),
          Flexible(
            child: Column(
              crossAxisAlignment:
              isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(
                    left: isSender ? 40 : 8,
                    right: isSender ? 8 : 40,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: bubbleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: isSender
                          ? const Radius.circular(18)
                          : const Radius.circular(4),
                      bottomRight: isSender
                          ? const Radius.circular(4)
                          : const Radius.circular(18),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: isSender
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      Text(
                        text,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                        ),
                        textAlign: isSender ? TextAlign.end : TextAlign.start,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        timeText,
                        style: TextStyle(
                          fontSize: 10,
                          color: timeColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isSender)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CircleAvatar(
                radius: 16,
                backgroundImage: senderImageUrl.startsWith('http')
                    ? NetworkImage(senderImageUrl)
                    : AssetImage(senderImageUrl) as ImageProvider,
              ),
            ),
        ],
      ),
    );
  }
}