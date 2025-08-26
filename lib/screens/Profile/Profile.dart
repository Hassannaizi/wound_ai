import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';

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
    final locale = Provider.of<LocalizationService>(context);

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
        title: Text(
          locale.text("my_profile"),
          style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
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
                  locale.text("profile"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const UpdateProfile()),
                    );
                  },
                ),
                buildMenuItem(Icons.favorite_border, locale.text("favorite")),

                buildMenuItem(
                  Icons.payment,
                  locale.text("payment_method"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PaymentMethodScreen()),
                    );
                  },
                ),

                buildMenuItem(
                  Icons.privacy_tip_outlined,
                  locale.text("privacy_policy"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PrivacyPolicyScreen()),
                    );
                  },
                ),

                buildMenuItem(
                  Icons.settings,
                  locale.text("setting"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SettingsScreen()),
                    );
                  },
                ),

                buildMenuItem(
                  Icons.help_outline,
                  locale.text("help"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HelpCenterFAQ()),
                    );
                  },
                ),

                buildMenuItem(
                  Icons.logout,
                  locale.text("logout"),
                  onTap: () {
                    _showLogoutDialog(context, locale);
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 2,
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

  Widget buildMenuItem(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title, style: const TextStyle(fontSize: 16, color: Colors.black)),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.blue, size: 18),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context, LocalizationService locale) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(
          child: Text(
            locale.text("logout"),
            style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ),
        content: Text(
          locale.text("logout_confirmation"),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.black),
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(locale.text("cancel"), style: const TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => Welcomescreen()),
                    (route) => false,
              );
            },
            child: Text(locale.text("yes_logout"), style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
