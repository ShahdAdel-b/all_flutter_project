import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// APP ROOT
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task 3',
      theme: ThemeData(
        primaryColor: Colors.purple,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.purple,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const FirstPage(),
    );
  }
}

// PAGE 1
class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {

  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الصفحة الرئيسية")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [


            TextField(
              controller: controller1,
              decoration: const InputDecoration(
                labelText: "TextField 1",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),


            TextField(
              controller: controller2,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "TextField 2",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),


            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    controller2.text = controller1.text;
                  });
                },
                child: const Text("إظهار النص في الحقل الثاني"),
              ),
            ),

            const SizedBox(height: 10),

            // BUTTON NAVIGATE
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SecondPage(text: controller1.text),
                    ),
                  );
                },
                child: const Text("انتقال إلى الصفحة الثانية"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PAGE 2
class SecondPage extends StatelessWidget {
  final String text;

  const SecondPage({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الصفحة الثانية")),
      body: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
