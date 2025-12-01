import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isSender;
  final DateTime time;
  final String senderImageUrl;
  final String senderName;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isSender,
    required this.time,
    required this.senderImageUrl,
    required this.senderName,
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
        // textDirection: TextDirection.rtl, // إضافة هذا السطر للاتجاه العربي
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: isSender
            ? MainAxisAlignment.start
            : MainAxisAlignment.end, // عكس الاتجاه
        children: [
          if (!isSender)
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 12, left: 8), // تعديل المسافات
              child: CircleAvatar(
                radius: 16,
                backgroundImage: senderImageUrl.startsWith('http')
                    ? NetworkImage(senderImageUrl)
                    : AssetImage(senderImageUrl) as ImageProvider,
              ),
            ),
          Flexible(
            child: Column(
              crossAxisAlignment: isSender
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.end, // عكس الاتجاه
              children: [
                Container(
                  margin: EdgeInsets.only(
                    right: isSender ? 40 : 8, // تعديل المسافات للاتجاه العربي
                    left: isSender ? 8 : 40,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: bubbleColor,
                    borderRadius: BorderRadius.only(
                      topRight: const Radius.circular(18),
                      topLeft: const Radius.circular(18),
                      bottomRight: isSender
                          ? const Radius.circular(18)
                          : const Radius.circular(4),
                      bottomLeft: isSender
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
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.end, // عكس الاتجاه
                    children: [
                      Text(
                        text,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontFamily: 'Cairo', // إضافة الخط العربي
                        ),
                        textAlign: isSender
                            ? TextAlign.start
                            : TextAlign.end, // عكس الاتجاه
                        // textDirection: TextDirection.rtl, // تحديد اتجاه النص
                      ),
                      const SizedBox(height: 4),
                      Text(
                        timeText,
                        style: TextStyle(
                          fontSize: 10,
                          color: timeColor,
                          fontFamily: 'Cairo', // إضافة الخط العربي
                        ),
                        // textDirection: TextDirection.rtl, // تحديد اتجاه النص
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isSender)
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 12, right: 8), // تعديل المسافات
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
