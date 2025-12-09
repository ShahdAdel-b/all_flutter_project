import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> orders = [
      {
        'id': '#1023',
        'items': 'بيتزا ببروني + شيبس',
        'status': 'تم التوصيل',
      },
      {
        'id': '#1024',
        'items': 'برجر دجاج',
        'status': 'قيد التحضير',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('طلباتي'),
        backgroundColor: const Color(0xFFB71C1C),
      ),
      backgroundColor: const Color(0xFFFFF4EA),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(Icons.receipt_long),
              title: Text('الطلب ${order['id']}'),
              subtitle: Text(order['items']!),
              trailing: Text(order['status']!),
            ),
          );
        },
      ),
    );
  }
}
