import 'package:flutter/material.dart';
import 'cart_store.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  @override
  Widget build(BuildContext context) {
    final items = CartStore.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('السلة'),
        backgroundColor: const Color(0xFFB71C1C),
      ),
      backgroundColor: const Color(0xFFFFF4EA),

      body: items.isEmpty
          ? const Center(child: Text('السلة فارغة'))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                final item = items[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.asset(item.image, width: 50),
                    title: Text(item.name),
                    subtitle: Text('${item.price}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              CartStore.decrease(item.name);
                            });
                          },
                        ),
                        Text(item.quantity.toString(),
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              CartStore.increase(item.name);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),


          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'الإجمالي: ${CartStore.total.toStringAsFixed(0)} ريال',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFB300),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CheckoutPage()),
                    );
                  },
                  child: const Text('إتمام الطلب'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
