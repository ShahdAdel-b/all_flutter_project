import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool darkMode = false;
  bool autoUpdate = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          // -------- GENERAL --------
          buildTitle("General"),
          buildSwitch(Icons.notifications, "Notifications", notifications,
                  (val) => setState(() => notifications = val)),
          buildSwitch(Icons.brightness_6, "Dark Mode", darkMode,
                  (val) => setState(() => darkMode = val)),
          buildSwitch(Icons.system_update, "Auto Update", autoUpdate,
                  (val) => setState(() => autoUpdate = val)),

          const SizedBox(height: 15),

          // -------- ACCOUNT --------
          buildTitle("Account"),
          buildOption(Icons.person, "Profile"),
          buildOption(Icons.lock, "Privacy"),
          buildOption(Icons.security, "Security"),

          const SizedBox(height: 15),

          // -------- OTHER --------
          buildTitle("Other"),
          buildOption(Icons.info, "About App"),
          buildOption(Icons.help, "Help Center"),
          buildOption(Icons.logout, "Logout"),
        ],
      ),
    );
  }

  Widget buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.deepPurple,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildSwitch(
      IconData icon,
      String title,
      bool value,
      Function(bool) onChanged
      ) {
    return Card(
      child: SwitchListTile(
        secondary: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget buildOption(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: () {},
      ),
    );
  }
}
