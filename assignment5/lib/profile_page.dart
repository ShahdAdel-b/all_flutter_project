import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile page")),
      body: ListView(
        children: [

          Container(
            height: 300,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purple],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [

                CircleAvatar(
                  radius: 55,

                ),

                SizedBox(height: 15),

                Text(
                  "Shahd Adel Bamousa",
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),

                Text(
                  "IT Student",
                  style: TextStyle(color: Colors.white70),
                )
              ],
            ),
          ),

          Card(
            margin: const EdgeInsets.all(15),
            color: Colors.purple.shade100,
            child: Column(
              children: const [

                ListTile(
                  leading: Icon(Icons.email),
                  title: Text("myemail@gmail.com"),
                ),

                Divider(),

                ListTile(
                  leading: Icon(Icons.phone),
                  title: Text("7777777"),
                ),

              ],
            ),
          ),

          buildCard("Skills", "Flutter\nUI Design, Artist"),
          buildCard("Work Experience", "Not yet but soon"),

        ],
      ),
    );
  }

  static Widget buildCard(String title, String content) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            Text(content, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
