import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:owner/core/models/orders_model.dart';
import 'package:owner/core/models/user_model.dart';
import 'package:owner/core/view_models/orders_provider.dart';
import 'package:owner/ui/constants/app_constants.dart';
import 'package:provider/provider.dart';

import '../routes/route_name.dart';

class OrdersList extends StatelessWidget {
  const OrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('الطلبات', style: TextStyle(fontSize: 20)),
        centerTitle: true,
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: Provider.of<OrdersProvider>(context).ordersWithUsers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('حدث خطأ: ${snapshot.error}'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('لا توجد طلبات متاحة.'),
            );
          }

          final ordersWithUsers = snapshot.data!;

          const statusPriority = {
            'معلق': 1,
            'تم الاستلام': 2,
            'تم التأكيد': 3,
            'تم التوصيل': 4,
            'تم التأكيد من العميل': 5,
          };

          ordersWithUsers.sort((a, b) {
            OrdersModel orderA = a['order'];
            OrdersModel orderB = b['order'];

            int priorityA = statusPriority[orderA.status] ?? 100;
            int priorityB = statusPriority[orderB.status] ?? 100;

            if (priorityA != priorityB) {
              return priorityA.compareTo(priorityB);
            }

            DateTime dateA = DateTime.parse(orderA.createdAt);
            DateTime dateB = DateTime.parse(orderB.createdAt);

            return dateA.compareTo(dateB);
          });

          return ListView.builder(
            itemCount: ordersWithUsers.length,
            itemBuilder: (context, index) {
              final orderDataWithUser = ordersWithUsers[index];
              final OrdersModel order = orderDataWithUser['order'];
              final WholesalerModel wholesaler = orderDataWithUser['user'];

              return Card(
                margin: const EdgeInsets.all(8),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 14, bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Card(
                              child: ListTile(
                                title: Text(
                                  '${index + 1}. ${wholesaler.nametrading}',
                                  style: const TextStyle(fontSize: 16),
                                ),
                                leading: Icon(
                                  Icons.person,
                                  color: Theme.of(context).iconTheme.color,
                                ),
                                onTap: () {
                                  Navigator.of(context).pushNamed(
                                    RouteName.userDetailsScreen,
                                    arguments: {'user': wholesaler},
                                  );
                                },
                              ),
                            ),
                            ListTile(
                              title: const Text('حالة الطلب'),
                              leading: Icon(
                                Icons.swap_horiz,
                                color: Theme.of(context).iconTheme.color,
                              ),
                              trailing: DropdownButton<String>(
                                value: order.status,
                                items: <String>[
                                  'معلق',
                                  'تم الاستلام',
                                  'تم التأكيد',
                                  'تم التوصيل',
                                  if (order.status == 'تم التأكيد من العميل')
                                    'تم التأكيد من العميل',
                                ].map((String value) {
                                  String displayValue = value == 'تم التأكيد'
                                      ? 'في الطريق'
                                      : value == 'تم التأكيد من العميل'
                                          ? 'تم التأكيد من العميل'
                                          : value;
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(displayValue),
                                  );
                                }).toList(),
                                onChanged: order.status == 'تم التأكيد من العميل'
                                    ? null // تعطيل التفاعل في حالة "تم التأكيد من العميل"
                                    : (String? newValue) async {
                                        if (newValue != null) {
                                          try {
                                            var fireStore;
                                            await fireStore
                                                .collection('orders')
                                                .doc(order.orderId)
                                                .update({
                                              'status': newValue,
                                              'updatedAt': DateTime.now()
                                                  .toIso8601String(),
                                            });
                                          } catch (e) {
                                            rethrow;
                                          }
                                        }
                                      },
                              ),
                            ),
                            iconAndText(
                              icon: Icons.attach_money,
                              text: "المبلغ الإجمالي: \$${order.totalAmount}",
                              context: context,
                            ),
                            iconAndText(
                              icon: Icons.calendar_month_outlined,
                              text: order.createdAt.formattedDate(),
                              context: context,
                            ),
                            iconAndText(
                              icon: Icons.phone_android,
                              text: wholesaler.phone.toString(),
                              context: context,
                            ),
                            iconAndText(
                              icon: mShippingAddress,
                              text: wholesaler.address,
                              context: context,
                            ),
                            ListView.builder(
                              itemCount: order.products.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final prod = order.products[index];
                                return Column(
                                  children: [
                                    const Divider(),
                                    ListTile(
                                      title: Text(
                                        '${index + 1}. ${prod.productName}',
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                      trailing: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'الكمية: ${prod.quantity}',
                                            style:
                                                const TextStyle(fontSize: 14),
                                          ),
                                          Text(
                                            'السعر: \$${prod.pricePerUnit}',
                                            style:
                                                const TextStyle(fontSize: 14),
                                          ),
                                        ],
                                      ),
                                      onTap: () {
                                        Navigator.of(context).pushNamed(
                                          RouteName.productDetailScreen,
                                          arguments: {
                                            'productId': prod.productId,
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  ListTile iconAndText({
    required String text,
    required IconData icon,
    required BuildContext context,
  }) {
    return ListTile(
      title: Text(text, style: const TextStyle(fontSize: 16)),
      leading: Icon(
        icon,
        color: Theme.of(context).iconTheme.color,
      ),
    );
  }
}

class FirebaseFirestore {
  collection(String s) {}
}

extension on String {
  String formattedDate() {
    try {
      DateTime dateTime = DateTime.parse(this);
      return DateFormat('d MMMM y', 'ar')
          .format(dateTime); // تنسيق التاريخ باللغة العربية
    } catch (e) {
      return 'تاريخ غير صالح';
    }
  }
}
