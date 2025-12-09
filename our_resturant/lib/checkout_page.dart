import 'package:flutter/material.dart';
import 'cart_store.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = CartStore.items;
    final total = CartStore.total;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4EA),
      appBar: AppBar(
        title: const Text('إتمام الطلب'),
        backgroundColor: const Color(0xFFB71C1C),
      ),
      body: items.isEmpty
          ? const Center(
        child: Text(
          'سلتك فارغة 🛒',
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(item.image,
                          width: 50, fit: BoxFit.cover),
                    ),
                    title: Text(item.name,
                        style:
                        const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      'الكمية: ${item.quantity}',
                    ),
                    trailing: Text(item.price),
                  ),
                );
              },
            ),
          ),

          // المجموع كله
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 8),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'الإجمالي:',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${total.toInt()} ريال يمني',
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFD84315)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),


                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      CartStore.clear();

                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          title: const Text('تم الطلب 🎉'),
                          content:
                          const Text('تم استلام طلبك بنجاح!'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: const Text('موافق'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text(
                      'تأكيد الطلب',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
