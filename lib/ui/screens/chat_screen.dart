// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:owner/core/models/order_item.dart';
// import 'package:owner/ui/screens/inner_screens/message_bubble.dart';
// import 'package:owner/ui/screens/inner_screens/order_table.dart';
//
// class ChatScreen extends StatefulWidget {
//   final String chatId;
//   final String senderName;
//   final String receiverName;
//   final bool isWholesaler;
//   final String receiverImageUrl;
//   final String senderImageUrl;
//
//   const ChatScreen({
//     super.key,
//     required this.chatId,
//     required this.senderName,
//     required this.receiverName,
//     this.isWholesaler = false,
//     required this.receiverImageUrl,
//     required this.senderImageUrl,
//   });
//
//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   List<Map<String, dynamic>> messages = [];
//   List<OrderItem> orderItems = [];
//   final TextEditingController _messageController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
//   bool _isSending = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadInitialData();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _scrollToBottom();
//     });
//   }
//
//   @override
//   void dispose() {
//     _messageController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _loadInitialData() {
//     // Simulate loading initial messages
//     Future.delayed(const Duration(milliseconds: 300), () {
//       setState(() {
//         messages = [
//           {
//             "type": "text",
//             "text": "مرحباً، كيف يمكنني مساعدتك اليوم؟",
//             "isSender": false,
//             "time": DateTime.now().subtract(const Duration(minutes: 5)),
//             "senderImageUrl": widget.receiverImageUrl,
//           },
//           {
//             "type": "text",
//             "text": "أريد معرفة أسعار بعض المنتجات",
//             "isSender": true,
//             "time": DateTime.now().subtract(const Duration(minutes: 3)),
//             "senderImageUrl": widget.senderImageUrl,
//           }
//         ];
//       });
//       _loadOrderFromJson();
//     });
//   }
//
//   void _loadOrderFromJson() {
//     String jsonData = '''
//       [
//         {"productName": "سكر", "quantity": 10, "price": null},
//         {"productName": "شاي", "quantity": 5, "price": null},
//         {"productName": "قهوة", "quantity": 3, "price": null},
//         {"productName": "حليب", "quantity": 7, "price": null}
//       ]
//     ''';
//
//     final List parsedList = json.decode(jsonData);
//     setState(() {
//       orderItems = parsedList.map((e) => OrderItem.fromJson(e)).toList();
//       messages.insert(0, {
//         "type": "order",
//         "data": orderItems,
//         "time": DateTime.now(),
//         "isSender": false,
//         "senderImageUrl": widget.receiverImageUrl,
//       });
//       _scrollToBottom();
//     });
//   }
//
//   void _sendMessage(String text) {
//     if (text.trim().isEmpty || _isSending) return;
//
//     setState(() {
//       _isSending = true;
//       messages.insert(0, {
//         "type": "text",
//         "text": text,
//         "isSender": true,
//         "time": DateTime.now(),
//         "senderImageUrl": widget.senderImageUrl,
//       });
//     });
//
//     // Simulate message sending delay
//     Future.delayed(const Duration(milliseconds: 500), () {
//       setState(() {
//         _isSending = false;
//         _messageController.clear();
//         _scrollToBottom();
//       });
//     });
//   }
//
//   void _updatePrice(OrderItem updatedItem, double price) {
//     setState(() {
//       updatedItem.price = price;
//       for (var msg in messages) {
//         if (msg['type'] == 'order') {
//           final List<OrderItem> items = msg['data'];
//           final index =
//               items.indexWhere((i) => i.productName == updatedItem.productName);
//           if (index != -1) {
//             items[index].price = price;
//           }
//         }
//       }
//     });
//   }
//
//   void _scrollToBottom() {
//     if (_scrollController.hasClients) {
//       _scrollController.animateTo(
//         0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   Widget _buildMessageInput() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 1,
//             blurRadius: 3,
//             offset: const Offset(0, -1),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _messageController,
//               decoration: InputDecoration(
//                 hintText: 'اكتب رسالة...',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.attach_file),
//                   onPressed: () {
//                     // Add attachment functionality
//                   },
//                 ),
//               ),
//               onSubmitted: _sendMessage,
//             ),
//           ),
//           const SizedBox(width: 8),
//           CircleAvatar(
//             backgroundColor: Colors.blue,
//             child: IconButton(
//               icon: _isSending
//                   ? const SizedBox(
//                       width: 20,
//                       height: 20,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const Icon(Icons.send, color: Colors.white),
//               onPressed: () => _sendMessage(_messageController.text),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Row(
//           children: [
//             CircleAvatar(
//               backgroundImage: widget.receiverImageUrl.startsWith('http')
//                   ? NetworkImage(widget.receiverImageUrl)
//                   : AssetImage(widget.receiverImageUrl) as ImageProvider,
//             ),
//             const SizedBox(width: 12),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.receiverName,
//                   style: const TextStyle(fontSize: 16),
//                 ),
//                 const Text(
//                   'متصل الآن',
//                   style: TextStyle(fontSize: 12),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.more_vert),
//             onPressed: () {
//               // Add more options
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.grey[50],
//                 image: const DecorationImage(
//                   image: AssetImage('assets/images/chat_bg.png'),
//                   fit: BoxFit.cover,
//                   opacity: 0.05,
//                 ),
//               ),
//               child: messages.isEmpty
//                   ? const Center(
//                       child: CircularProgressIndicator(),
//                     )
//                   : ListView.builder(
//                       controller: _scrollController,
//                       reverse: true,
//                       padding: const EdgeInsets.symmetric(
//                           vertical: 16, horizontal: 8),
//                       itemCount: messages.length,
//                       itemBuilder: (context, index) {
//                         final msg = messages[index];
//                         if (msg['type'] == 'text') {
//                           return MessageBubble(
//                             text: msg['text'],
//                             isSender: msg['isSender'],
//                             time: msg['time'],
//                             senderImageUrl: msg['senderImageUrl'],
//                           );
//                         } else if (msg['type'] == 'order') {
//                           return Container(
//                             margin: const EdgeInsets.symmetric(
//                                 vertical: 8, horizontal: 4),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.grey.withOpacity(0.1),
//                                   spreadRadius: 2,
//                                   blurRadius: 4,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: OrderTable(
//                               orderItems: msg['data'],
//                               isWholesaler: widget.isWholesaler,
//                               onPriceEntered: _updatePrice,
//                               senderImageUrl: msg['senderImageUrl'],
//                               isSender: msg['isSender'],
//                               time: msg['time'],
//                             ),
//                           );
//                         }
//                         return const SizedBox.shrink();
//                       },
//                     ),
//             ),
//           ),
//           _buildMessageInput(),
//         ],
//       ),
//     );
//   }
// }
