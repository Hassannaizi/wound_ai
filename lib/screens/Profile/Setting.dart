import 'package:flutter/material.dart';
import '../Notification_chat/Notification.dart';
import 'Notification_Setting.dart';
import 'Password_Manager.dart';
 // Import your notification screen

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: ListView(
        children: [
          const SizedBox(height: 20),

          // Notification Setting
          ListTile(
            leading: const Icon(Icons.notifications_active, color: Colors.blue),
            title: const Text("Notification Setting",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.arrow_forward_ios,
                size: 18, color: Colors.blue),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationSettingsScreen(),
                ),
              );
            },
          ),

          const Divider(),

          // Notifications List
          ListTile(
            leading: const Icon(Icons.notifications_none, color: Colors.blue),
            title: const Text("Notifications",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.arrow_forward_ios,
                size: 18, color: Colors.blue),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationSettingsScreen(),
                ),
              );
            },
          ),

          const Divider(),

          // Password Manager
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.blue),
            title: const Text(
              "Password Manager",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.blue),
            onTap: () {
              print("Password Manager tapped");
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PasswordManagerScreen(),
                ),
              );
            },


          ),

          const Divider(),

          // Delete Account
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text("Delete Account",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.red)),
            onTap: () {
              // TODO: Show delete confirmation
            },
          ),
        ],
      ),
    );
  }
}
