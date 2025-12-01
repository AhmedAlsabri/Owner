import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:owner/core/models/order_model.dart';

import '../../../core/models/order_item.dart';

class OrderTable extends StatelessWidget {
  final List<OrderModel> orderItems;
  final bool isWholesaler;
  final Function(OrderModel item, int price)? onPriceEntered;
  final String senderImageUrl;
  final bool isSender;
  final DateTime time;

  const OrderTable({
    super.key,
    required this.orderItems,
    required this.isWholesaler,
    this.onPriceEntered,
    required this.senderImageUrl,
    required this.isSender,
    required this.time, required bool isEditable, required String senderName,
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
      child: Column(
        crossAxisAlignment:
            isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(
              left: isSender ? 40 : 8,
              right: isSender ? 8 : 40,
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
            child: Table(
              border: TableBorder.all(color: Colors.transparent),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                TableRow(
                  decoration: BoxDecoration(
                    color: bubbleColor?.withOpacity(isSender ? 1 : 0.7),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                    ),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text("المنتج",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: textColor)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text("الكمية",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: textColor)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text("السعر",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: textColor)),
                    ),
                  ],
                ),
                ...orderItems.map((item) {
                  return TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(item.productName!,
                            style: TextStyle(color: textColor)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(item.quentity.toString(),
                            style: TextStyle(color: textColor)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: isWholesaler
                            ? TextField(
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: "أدخل السعر",
                                  hintStyle: TextStyle(color: timeColor),
                                  border: InputBorder.none,
                                ),
                                style: TextStyle(color: textColor),
                                onSubmitted: (value) {
                                  final price = double.tryParse(value);
                                  if (price != null && onPriceEntered != null) {
                                    onPriceEntered!(item, price as int);
                                  }
                                },
                              )
                            : Text(item.price?.toString() ?? "—",
                                style: TextStyle(color: textColor)),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 8, left: 8),
            child: Row(
              mainAxisAlignment:
                  isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                if (!isSender)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: CircleAvatar(
                      radius: 12,
                      backgroundImage: senderImageUrl.startsWith('http')
                          ? NetworkImage(senderImageUrl)
                          : AssetImage(senderImageUrl) as ImageProvider,
                    ),
                  ),
                Text(
                  timeText,
                  style: TextStyle(
                    fontSize: 10,
                    color: timeColor,
                  ),
                ),
                if (isSender)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: CircleAvatar(
                      radius: 12,
                      backgroundImage: senderImageUrl.startsWith('http')
                          ? NetworkImage(senderImageUrl)
                          : AssetImage(senderImageUrl) as ImageProvider,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
