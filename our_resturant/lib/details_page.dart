import 'package:flutter/material.dart';
import 'cart_store.dart';

class DetailsPage extends StatefulWidget {
  final String name;
  final String image;
  final String price;

  const DetailsPage({
    super.key,
    required this.name,
    required this.image,
    required this.price,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        backgroundColor: const Color(0xFFB71C1C),
      ),
      backgroundColor: const Color(0xFFFFF4EA),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(widget.image, height: 220, fit: BoxFit.cover),
            ),

            const SizedBox(height: 16),
            // حق السعر
            Text(widget.price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            const SizedBox(height: 24),
            // حق الكمية
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                IconButton(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (qty > 1) {
                      setState(() => qty--);
                    }
                  },
                ),

                Text(
                  '$qty',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => setState(() => qty++),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ضف للسلة
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFB300),
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: () {

                for (int i = 0; i < qty; i++) {
                  CartStore.addItem(
                    widget.name,
                    widget.image,
                    widget.price,
                  );
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('تمت إضافة $qty إلى السلة ✅')),
                );

                Navigator.pop(context);
              },
              child: const Text('أضف إلى السلة'),
            )
          ],
        ),
      ),
    );
  }
}
