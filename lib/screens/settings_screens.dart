import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) toggleTheme;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  String userName = "Maliyah Fleming";
  String fitnessGoal = "Build muscle";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Profile
            const Text(
              "Profile",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(userName),
              subtitle: Text("Fitness goal: $fitnessGoal"),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                },
              ),
            ),
            const Divider(height: 32),

            // Appearance Section 
            const Text(
              "Appearance",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              title: const Text("Dark Mode"),
              value: widget.isDarkMode, // linked to app-wide theme
              onChanged: widget.toggleTheme,
              secondary: const Icon(Icons.brightness_6),
            ),
            const Divider(height: 32),

            // Notifications 
            const Text(
              "Notifications",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              title: const Text("Enable Notifications"),
              value: notificationsEnabled,
              onChanged: (val) {
                setState(() {
                  notificationsEnabled = val;
                });
              },
              secondary: const Icon(Icons.notifications),
            ),
            const Divider(height: 32),

            // Data Management 
            const Text(
              "Data",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text("Reset Data"),
              onTap: () {
              },
            ),
            const Divider(height: 32),

            // Logout Section 
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Log Out"),
              onTap: () {
              },
            ),
          ],
        ),
      ),
    );
  }
}