import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String? selectedText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("نص الـ AppBar"),
        backgroundColor: Colors.blueGrey,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                selectedText = value;
              });
              print(value);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: "النقطة الأولى",
                child: Text("النقطة الأولى"),
              ),
              PopupMenuItem(
                value: "النقطة الثانية",
                child: Text("النقطة الثانية"),
              ),
              PopupMenuItem(
                value: "النقطة الثالثة",
                child: Text("النقطة الثالثة"),
              ),
            ],
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  "رأس القائمة",
                  style: TextStyle(
                    color: Colors.yellow,
                    fontSize: 30,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text(
                "الصفحة الرئيسية",
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 30,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text(
                "الإعدادات",
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 30,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text(
                "حول التطبيق",
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 30,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// ✅ النص المختار من القائمة
            if (selectedText != null)
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  selectedText!,
                  style: const TextStyle(
                    color: Colors.yellow,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            /// ✅ الأزرار الثلاثة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    print("Button 1 pressed");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  child: const Text("زر 1"),
                ),
                ElevatedButton(
                  onPressed: () {
                    print("Button 2 pressed");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  child: const Text("زر 2"),
                ),
                ElevatedButton(
                  onPressed: () {
                    print("Button 3 pressed");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  child: const Text("زر 3"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ✅ زر "I am Shahd Bamusa"
            ElevatedButton(
              onPressed: () {
                print("I am Shahd Bamusa");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              child: const Text("oppressed"),
            ),

            const SizedBox(height: 10),
            const Text(
              "Shahd Bamusa",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            /// ✅ الكولوم داخل رو داخله كولوم داخله كولوم فيها نص طويل مع التمرير
            SizedBox(
              height: 200,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Column(
                      children: [
                        Column(
                          children: [
                            const SizedBox(
                              width: 1000,
                              height: 200,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.vertical,
                                child: Text(
                                  "هذا نص ط",
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
