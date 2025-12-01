class Conversation {
  final String chatId;
  final String senderName;
  final String receiverName;
  final String lastMessage;
  final DateTime timestamp;
  final int unreadMessagesCount;
  final String receiverImageUrl;

  Conversation({
    required this.chatId,
    required this.senderName,
    required this.receiverName,
    required this.lastMessage,
    required this.timestamp,
    required this.unreadMessagesCount,
    required this.receiverImageUrl, // ✅ أضف هذا هنا كمُعامل مسمى
  });

  // تحويل من JSON
  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      chatId: json['chatId'],
      senderName: json['senderName'],
      receiverName: json['receiverName'],
      lastMessage: json['lastMessage'],
      timestamp: DateTime.parse(json['timestamp']),
      unreadMessagesCount: json['unreadMessagesCount'] ?? 0,
      receiverImageUrl: json['receiverImageUrl'] ?? '', // ✅ دعم الصورة من JSON
    );
  }

  // تحويل إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'chatId': chatId,
      'senderName': senderName,
      'receiverName': receiverName,
      'lastMessage': lastMessage,
      'timestamp': timestamp.toIso8601String(),
      'unreadMessagesCount': unreadMessagesCount,
      'receiverImageUrl': receiverImageUrl, // ✅ أضف الصورة هنا أيضاً
    };
  }
}

List<Conversation> mockConversations = [
  Conversation(
    chatId: '1',
    senderName: 'تاجر الجملة',
    receiverName: 'متجر النور',
    lastMessage: 'تم تعديل الأسعار',
    timestamp: DateTime.now().subtract(Duration(minutes: 5)),
    unreadMessagesCount: 2,
    receiverImageUrl: 'assets/images/cargo.png',
  ),
  Conversation(
    chatId: '2',
    senderName: 'تاجر الجملة',
    receiverName: 'صيدلية الشفاء',
    lastMessage: 'جاري تجهيز الطلب',
    timestamp: DateTime.now().subtract(Duration(hours: 1)),
    unreadMessagesCount: 0,
    receiverImageUrl: 'assets/images/cargo.png',
  ),
];
