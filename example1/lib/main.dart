import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layout Examples',
      home: const LayoutExamples(),
    );
  }
}

class LayoutExamples extends StatelessWidget {
  const LayoutExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // ===== Container Example =====
          const Text(
            'Container Example',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Center(
            child: Container(
              width: 200,
              height: 100,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Text(
                  'Hello Container!',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          const Divider(height: 40),

          // ===== Expanded Example =====
          const Text(
            'Expanded Example',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(height: 50, color: Colors.red),
              ),
              Expanded(
                flex: 1,
                child: Container(height: 50, color: Colors.green),
              ),
            ],
          ),

          const Divider(height: 40),

          // ===== Stack Example =====
          const Text(
            'Stack & Positioned Example',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  color: Colors.yellow,
                ),
                Container(
                  width: 150,
                  height: 150,
                  color: Colors.blue,
                ),
                const Positioned(
                  bottom: 10,
                  right: 10,
                  child: Text(
                    'Overlay',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 40),

          // ===== ListView Example =====
          const Text(
            'ListView Example',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Phone'),
            subtitle: const Text('Tap to call'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: const Text('Tap to email'),
            onTap: () {},
          ),

          const Divider(height: 40),

          // ===== Custom Stateful Widget =====
          const Text(
            'Custom Stateful Widget (Like Button)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Center(
            child: LikeButton(initialIsLiked: false),
          ),
        ],
      ),
    );
  }
}

// ===== Reusable Stateful Widget =====
class LikeButton extends StatefulWidget {
  final bool initialIsLiked;

  const LikeButton({
    super.key,
    this.initialIsLiked = false,
  });

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.initialIsLiked;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.grey,
        size: 32,
      ),
      onPressed: _toggleLike,
    );
  }
}
