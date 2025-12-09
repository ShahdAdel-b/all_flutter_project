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
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool showName = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber[800],
        title: const Text(
          'The Appbar',
          style: TextStyle(fontSize: 22, color: Colors.black),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'نقطة أولى',
                child: Text(
                  'نقطة أولى',
                  style: TextStyle(color: Colors.yellow, fontSize: 30),
                ),
              ),
              const PopupMenuItem(
                value: 'نقطة ثانية',
                child: Text(
                  'نقطة ثانية',
                  style: TextStyle(color: Colors.yellow, fontSize: 30),
                ),
              ),
              const PopupMenuItem(
                value: 'نقطة ثالثة',
                child: Text(
                  'نقطة ثالثة',
                  style: TextStyle(color: Colors.yellow, fontSize: 30),
                ),
              ),
            ],
            onSelected: (value) {
              print(value);
            },
          ),
        ],
      ),


      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue[800]),
              child: const Center(
                child: Text(
                  'رأس القائمة',
                  style: TextStyle(color: Colors.yellow, fontSize: 30),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.star),
              title: const Text(
                'العنصر الأول',
                style: TextStyle(color: Colors.yellow, fontSize: 30),
              ),
              onTap: () {
                print('العنصر الأول');
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text(
                'العنصر الثاني',
                style: TextStyle(color: Colors.yellow, fontSize: 30),
              ),
              onTap: () {
                print('العنصر الثاني');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text(
                'العنصر الثالث',
                style: TextStyle(color: Colors.yellow, fontSize: 30),
              ),
              onTap: () {
                print('العنصر الثالث');
              },
            ),
          ],
        ),
      ),

      // body
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical, // تمرير عمودي
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal, // تمرير أفقي
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const SizedBox(height: 40),

                // الزر
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      showName = true;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber[800],
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 20),
                  ),
                  child: const Text(
                    'the name',
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),

                const SizedBox(height: 20),

                // النص يظهر بعد الضغط على الزر
                if (showName)
                  const Text(
                    'I am Shahd Bamusa',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                const SizedBox(height: 40),

                // النصوص الطويلة للتمرير
                Column(
                  children: List.generate(
                    30,
                        (index) => Row(
                      children: [
                        const Text(
                          'هذا نص المهمة الثانية للفلاتر من اجل التمرير عموديا و افقيا   ',
                          style: TextStyle(fontSize: 30),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
