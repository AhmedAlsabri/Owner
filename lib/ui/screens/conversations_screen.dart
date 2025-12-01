import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:owner/core/models/conversations_model.dart';
import 'package:owner/ui/screens/wholesaler_chat_screen.dart';

class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key});

  List<Conversation> get mockConversations => [
        Conversation(
          chatId: '1',
          senderName: 'تاجر الجملة',
          receiverName: 'متجر النور',
          lastMessage: 'تم تعديل الأسعار',
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          unreadMessagesCount: 2,
          receiverImageUrl: 'https://example.com/image1.jpg',
        ),
        Conversation(
          chatId: '2',
          senderName: 'تاجر الجملة',
          receiverName: 'صيدلية الشفاء',
          lastMessage: 'تم استلام الطلب',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          unreadMessagesCount: 0,
          receiverImageUrl: 'assets/images/cargo.png',
        ),
      ];

  String formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    if (difference.inMinutes < 1) return 'الآن';
    if (difference.inMinutes < 60) return '${difference.inMinutes} دقيقة';
    if (difference.inHours < 24) return '${difference.inHours} ساعة';
    return DateFormat('yyyy/MM/dd', 'ar').format(timestamp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المحادثات'),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: mockConversations.length,
        separatorBuilder: (context, index) => const Divider(height: 0),
        itemBuilder: (context, index) {
          final convo = mockConversations[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: convo.receiverImageUrl.startsWith('http')
                  ? NetworkImage(convo.receiverImageUrl)
                  : AssetImage(convo.receiverImageUrl) as ImageProvider,
              radius: 24,
            ),
            title: Text(
              convo.receiverName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(convo.lastMessage),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formatTime(convo.timestamp),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                if (convo.unreadMessagesCount > 0)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${convo.unreadMessagesCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WholesalerChatScreen(
                    chatId: convo.chatId,
                    senderName: convo.senderName,
                    receiverName: convo.receiverName,
                    receiverImageUrl: convo.receiverImageUrl,
                    senderImageUrl: 'assets/images/cargo.png',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
