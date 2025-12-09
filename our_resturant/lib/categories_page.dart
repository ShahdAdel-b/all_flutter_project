import 'package:flutter/material.dart';
import 'items_page.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الفئات'),
        backgroundColor: const Color(0xFFB71C1C),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          _categoryItem(context, 'بيتزا', Icons.local_pizza),
          _categoryItem(context, 'فاست فود', Icons.fastfood),
          _categoryItem(context, 'أكل صيني', Icons.ramen_dining),
          _categoryItem(context, 'سندويتشات', Icons.lunch_dining),

        ],
      ),
    );
  }

  Widget _categoryItem(BuildContext context, String title, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFD84315)),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ItemsPage(category: title),
            ),
          );
        },
      ),
    );
  }
}
