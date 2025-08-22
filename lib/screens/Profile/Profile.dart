import 'package:flutter/material.dart';

import '../HOME/Home.dart';
import '../Payments/PaymentsMethod.dart';
import '../auth/welcomeScreen.dart';
import 'Help&Center-FAQ.dart';
import 'Privacy&Policy.dart';
import 'Setting.dart';
import 'Update_Profile.dart';

class ProfileScreen extends StatelessWidget {
  final String doctorName;
  final String doctorImage;

  const ProfileScreen({
    Key? key,
    required this.doctorName,
    required this.doctorImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.blue),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DoctorDashboard()),
            );
          },
        ),
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.blue),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),

          // Profile Picture + Name
          Center(
            child: Column(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage(doctorImage),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.blue,
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  doctorName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Menu Options
          Expanded(
            child: ListView(
              children: [
                buildMenuItem(
                  Icons.person_outline,
                  "Profile",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const UpdateProfile()),
                    );
                  },
                ),
                buildMenuItem(Icons.favorite_border, "Favorite"),

                // ✅ Payment Method (for future screen)
                buildMenuItem(
                  Icons.payment,
                  "Payment Method",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PaymentMethodScreen()),
                    );
                  },
                ),

                // ✅ Privacy Policy Navigation
                buildMenuItem(
                  Icons.privacy_tip_outlined,
                  "Privacy Policy",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()),
                    );
                  },
                ),

                buildMenuItem(
                  Icons.settings,
                  "Setting",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SettingsScreen()),
                    );
                  },
                ),

                // ✅ Help Button
                buildMenuItem(
                  Icons.help_outline,
                  "Help",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const  HelpCenterFAQ()),
                    );
                  },
                ),

                // ✅ Logout with Popup
                buildMenuItem(
                  Icons.logout,
                  "Logout",
                  onTap: () {
                    _showLogoutDialog(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 2, // Profile tab active
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DoctorDashboard()),
            );
          } else if (index == 1) {
            Navigator.pushNamed(context, "/chat");
          } else if (index == 2) {
            // Already Profile
          } else if (index == 3) {
            Navigator.pushNamed(context, "/calendar");
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: ''),
        ],
      ),
    );
  }

  /// ✅ buildMenuItem with onTap
  Widget buildMenuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, color: Colors.black),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.blue, size: 18),
      onTap: onTap,
    );
  }

  /// ✅ Logout Confirmation Dialog
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Center(
          child: Text(
            "Logout",
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ),
        content: const Text(
          "Are you sure you want to log out?",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black),
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            onPressed: () {
              Navigator.pop(context); // Close dialog
            },
            child: const Text("Cancel", style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) =>  Welcomescreen()),
                    (route) => false,
              );
            },
            child: const Text("Yes, Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
