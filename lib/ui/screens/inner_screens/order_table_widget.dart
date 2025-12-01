import 'package:flutter/material.dart';

import '../../../core/models/product_order.dart';

class OrderTableWidget extends StatelessWidget {
  final List<ProductOrder> orders;
  final bool editable;
  final Function(int index, double newPrice)? onPriceChanged;

  const OrderTableWidget({
    super.key,
    required this.orders,
    this.editable = false,
    this.onPriceChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(2),
          1: FlexColumnWidth(1),
          2: FlexColumnWidth(2),
        },
        
        border: TableBorder.all(),
        children: [
          const TableRow(
            children: [
              Padding(padding: EdgeInsets.all(8), child: Text('المنتج')),
              Padding(padding: EdgeInsets.all(8), child: Text('الكمية')),
              Padding(padding: EdgeInsets.all(8), child: Text('السعر')),
            ],
          ),
          ...orders.asMap().entries.map((entry) {
            final index = entry.key;
            final order = entry.value;
            return TableRow(
              children: [
                Padding(
                    padding: const EdgeInsets.all(8), child: Text(order.name)),
                Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(order.quantity.toString())),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: editable
                      ? TextField(
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration:
                              const InputDecoration(hintText: 'أدخل السعر'),
                          onChanged: (value) {
                            final price = double.tryParse(value);
                            if (price != null && onPriceChanged != null) {
                              onPriceChanged!(index, price);
                            }
                          },
                        )
                      : Text(order.price?.toStringAsFixed(2) ?? '—'),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
