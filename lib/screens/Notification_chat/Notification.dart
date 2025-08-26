import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wound_buddy_new/Language/localization_service.dart';
import 'package:wound_buddy_new/screens/HOME/Home.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key, required List<Doctor> doctors}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationService>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          localization.text('notification'),
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () {},
            child: Text(localization.text('new'), style: TextStyle(color: Colors.white)),
          )
        ],
      ),

      body: Column(
        children: [
          // Filter Row
          Container(
            color: Colors.grey[200],
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () {},
                  child: Text(localization.text('today'), style: TextStyle(color: Colors.white)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                  ),
                  onPressed: () {},
                  child: Text(localization.text('all'), style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ),

          // Notifications list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                buildNotificationItem(
                    context,
                    localization.text('scheduled_appointment'),
                    "2 m",
                    localization.text('notification_desc_1')
                ),
                buildNotificationItem(
                    context,
                    localization.text('scheduled_change'),
                    "2 h",
                    localization.text('notification_desc_2')
                ),
                buildNotificationItem(
                    context,
                    localization.text('medical_notes'),
                    "3 h",
                    localization.text('notification_desc_3')
                ),
                const SizedBox(height: 10),
                Text(localization.text('yesterday'), style: TextStyle(fontWeight: FontWeight.bold)),
                buildNotificationItem(
                    context,
                    localization.text('scheduled_appointment'),
                    "1 d",
                    localization.text('notification_desc_1')
                ),
                const SizedBox(height: 10),
                const Text("15 April", style: TextStyle(fontWeight: FontWeight.bold)),
                buildNotificationItem(
                    context,
                    localization.text('medical_history_update'),
                    "5 d",
                    localization.text('notification_desc_2')
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: ''),
        ],
      ),
    );
  }

  Widget buildNotificationItem(BuildContext context, String title, String time, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(time, style: TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          Text(description, style: TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}