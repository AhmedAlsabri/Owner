
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:owner/core/models/order_model.dart';
import 'package:owner/core/services/order_api.dart';
// import 'package:owner/core/sevices/order_api.dart';
import 'package:owner/ui/screens/inner_screens/message_bubble.dart';
import 'package:owner/ui/screens/inner_screens/order_table.dart';

// import '../../core/models/order_item.dart';

class WholesalerChatScreen extends StatefulWidget {
  final String chatId;
  final String senderName;
  final String receiverName;
  final String receiverImageUrl;
  final String senderImageUrl;

  const WholesalerChatScreen({
    super.key,
    required this.chatId,
    required this.senderName,
    required this.receiverName,
    required this.receiverImageUrl,
    required this.senderImageUrl,
  });

  @override
  State<WholesalerChatScreen> createState() => _WholesalerChatScreenState();
}
  final ApiOrderService _apiService = ApiOrderService();

 List<OrderModel> cartItems = [];

  Future<void> fetchOrders() async {
    try {
      final orders = await _apiService.fetchOrders();
      print("Fetched Orders Successfully");
      cartItems = orders.map((order) => OrderModel.fromJson(order)).toList();
      print("تم جلب الطلب رقم: ${cartItems.isNotEmpty ? cartItems[0].idOrder : 'لا يوجد طلب'}");
    } catch (e) {
      print("Error fetching orders: $e");
    }
  }

class _WholesalerChatScreenState extends State<WholesalerChatScreen> {
  List<Map<String, dynamic>> messages = [];
  List<OrderModel>? currentOrderTable;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isSending = false;
  bool _isEditing = false;
  bool _showOrderButtons = false;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _loadMockData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
    _messageController.addListener(() {
      setState(() {
        _isTyping = _messageController.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadMockData() {
    currentOrderTable = [
      OrderModel(productName: 'معلبات طماطم', quantity: 5, idOrder: 1, quentity: 2, idRetrail: 4, idPro: 6, price: 999 ),
      OrderModel(productName: 'زيت دوار الشمس', quantity: 10, idOrder: 2, quentity: 5, idRetrail: 6, idPro: 7, price: 800),
    ];

    messages = [
      {
        "type": "order",
        "data": currentOrderTable,
        "time": DateTime.now().subtract(const Duration(minutes: 30)),
        "isSender": false,
        "senderImageUrl": widget.receiverImageUrl,
      },
      {
        "type": "text",
        "text": "مرحباً، أرجو إرسال الأسعار لهذه الكميات",
        "time": DateTime.now().subtract(const Duration(minutes: 32)),
        "isSender": false,
        "senderImageUrl": widget.receiverImageUrl,
      },
      {
        "type": "text",
        "text": "أهلاً بك، سأقوم بمراجعة الطلب وإرسال الأسعار قريباً",
        "time": DateTime.now().subtract(const Duration(minutes: 25)),
        "isSender": true,
        "senderImageUrl": widget.senderImageUrl,
      },
    ];
    setState(() {});
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty || _isSending) return;

    setState(() {
      _isSending = true;
      messages.insert(0, {
        "type": "text",
        "text": text,
        "isSender": true,
        "time": DateTime.now(),
        "senderImageUrl": widget.senderImageUrl,
      });
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _isSending = false;
        _messageController.clear();
        _scrollToBottom();
      });
    });
  }

  void _sendUpdatedOrderTable() {
    setState(() {
      messages.insert(0, {
        "type": "order",
        "data": currentOrderTable,
        "time": DateTime.now(),
        "isSender": true,
        "senderImageUrl": widget.senderImageUrl,
      });
      _showOrderButtons = false;
      _isEditing = false;
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _toggleEditOrder() {
    setState(() {
      _isEditing = !_isEditing;
      _showOrderButtons = _isEditing;
    });
  }

  String? _getDateHeader(int index) {
    if (index == messages.length - 1) {
      return DateFormat.yMMMMd('ar').format(messages[index]['time']);
    }
    final current = messages[index]['time'] as DateTime;
    final next = messages[index + 1]['time'] as DateTime;
    if (current.day != next.day ||
        current.month != next.month ||
        current.year != next.year) {
      return DateFormat.yMMMMd('ar').format(current);
    }
    return null;
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey, width: 0.2)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.grey),
            onPressed: () {},
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: const InputDecoration(
                hintText: 'اكتب رسالة...',
                border: InputBorder.none,
              ),
              onSubmitted: _sendMessage,
            ),
          ),
          _isSending
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: () => _sendMessage(_messageController.text),
                ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: widget.receiverImageUrl.startsWith('http')
                  ? NetworkImage(widget.receiverImageUrl)
                  : AssetImage(widget.receiverImageUrl) as ImageProvider,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.receiverName,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                Text(_isTyping ? 'يكتب الآن...' : 'متصل الآن',
                    style: const TextStyle(fontSize: 12, color: Colors.green)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.phone), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () => _showMoreOptions(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Container(
                color: Colors.grey.shade50,
                child: ListView.builder(
                  controller: _scrollController,
                  reverse: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final dateHeader = _getDateHeader(index);
                    return Column(
                      children: [
                        if (dateHeader != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  dateHeader,
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                            ),
                          ),
                        msg['type'] == 'text'
                            ? MessageBubble(
                                text: msg['text'],
                                isSender: msg['isSender'],
                                time: msg['time'],
                                senderImageUrl: msg['senderImageUrl'],
                                senderName: msg['isSender']
                                    ? widget.senderName
                                    : widget.receiverName,
                              )
                            : OrderTable(
                                orderItems: msg['data'],
                                isWholesaler: true,
                                isEditable: _isEditing && msg['isSender'],
                                onPriceEntered: (item, price) {
                                  setState(() {
                                    item.price = price;
                                  });
                                },
                                senderImageUrl: msg['senderImageUrl'],
                                isSender: msg['isSender'],
                                time: msg['time'],
                                senderName: msg['isSender']
                                    ? widget.senderName
                                    : widget.receiverName,
                              ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          if (_showOrderButtons)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _toggleEditOrder,
                    icon: const Icon(Icons.edit),
                    label: Text(_isEditing ? 'إلغاء التعديل' : 'تعديل الطلب'),
                  ),
                ),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _sendUpdatedOrderTable,
                    icon: const Icon(Icons.check),
                    label: const Text('إرسال التعديلات'),
                  ),
                ),
              ],
            ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('معلومات المحادثة'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text('حذف المحادثة'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.report),
              title: const Text('الإبلاغ عن مشكلة'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
