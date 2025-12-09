// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const String profileImageUrl = 'https://example.com/your-image.jpg';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: ProfilePage(imageUrl: profileImageUrl),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final String imageUrl;
  const ProfilePage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {

    final double screenWidth = MediaQuery.of(context).size.width;
    final double avatarSize = screenWidth * 0.32;

    return Scaffold(

      appBar: AppBar(
        elevation: 2,
        backgroundColor: const Color(0xFF7C4DFF),
        title: const Text('CV', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 28),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                    colors: [
                      Color(0xFF6A1B9A),
                      Color(0xFF8E24AA),
                      Color(0xFFAB47BC),
                    ],
                  ),
                ),
                child: Column(
                  children: [

                    CircleAvatar(
                      radius: avatarSize / 2,
                      backgroundColor: Colors.white24,
                      child: CircleAvatar(
                        radius: avatarSize / 2 - 6,

                        backgroundImage:  AssetImage('assets/images/profile_pic.jpg'),

                        onBackgroundImageError: (_, __) {},
                        child: imageUrl.isEmpty
                            ? const Icon(Icons.person, size: 48)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Shahd Adel Bamousa',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'IT student',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  margin: const EdgeInsets.only(top: 18, bottom: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xF2F1C1FF),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                    border: Border.all(color: const Color(0xFFE8DEFF)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14.0, vertical: 12.0),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Email',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'myemail@gmail.com',
                                textAlign: TextAlign.end,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, thickness: 0.6),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14.0, vertical: 12.0),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'phone number',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                '7777777',
                                textAlign: TextAlign.end,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, thickness: 0.6),

                      const SizedBox(height: 8),

                      // الأقسام: Skills - Work Experience - Education
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Column(
                          children: [
                            SectionCard(
                              title: 'Skills',
                              children: const [
                                Text('Flutter'),
                                SizedBox(height: 6),
                                Text('UI Design, artist'),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SectionCard(
                              title: 'Work Experience',
                              children: const [
                                Text('not yet but soon'),

                              ],
                            ),
                            const SizedBox(height: 12),
                            SectionCard(
                              title: 'Education',
                              children: const [
                                Text('IT student'),
                                SizedBox(height: 6),
                                Text('Online courses'),
                              ],
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              Container(
                height: 90,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const SectionCard({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: const Color(0xFFF0E8FF)),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: Color(0xFF600083),
            ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }
}
