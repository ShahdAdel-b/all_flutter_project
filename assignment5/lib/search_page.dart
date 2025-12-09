import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  final TextEditingController controller = TextEditingController();

  final List<String> items = [
    "Flutter Development",
    "UI Design",
    "Artificial Intelligence",
    "Cyber Security",
  ];

  List<String> filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = items;
  }

  void filter(String value) {
    setState(() {
      filtered = items
          .where((item) =>
          item.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: controller,
              onChanged: filter,
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.purple.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.search, color: Colors.deepPurple),
                    title: Text(filtered[index]),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
