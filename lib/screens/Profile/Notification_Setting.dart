import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({Key? key}) : super(key: key);

  @override
  _NotificationSettingsScreenState createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  // ✅ State for switches
  bool generalNotification = true;
  bool sound = true;
  bool soundCall = false;
  bool vibrate = true;
  bool specialOffers = false;
  bool payments = true;
  bool promoDiscount = true;
  bool cashback = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notification Settings",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.blue),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "General Notification",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),

          buildSwitchTile(Icons.notifications, "General Notification",
              generalNotification, (val) {
                setState(() => generalNotification = val);
              }),

          buildSwitchTile(Icons.volume_up, "Sound", sound, (val) {
            setState(() => sound = val);
          }),

          buildSwitchTile(Icons.call, "Sound Call", soundCall, (val) {
            setState(() => soundCall = val);
          }),

          buildSwitchTile(Icons.vibration, "Vibrate", vibrate, (val) {
            setState(() => vibrate = val);
          }),

          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Special Offers",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),

          buildSwitchTile(Icons.local_offer, "Promo and Discount",
              promoDiscount, (val) {
                setState(() => promoDiscount = val);
              }),

          buildSwitchTile(Icons.account_balance_wallet, "Payments", payments,
                  (val) {
                setState(() => payments = val);
              }),

          buildSwitchTile(Icons.card_giftcard, "Cashback", cashback, (val) {
            setState(() => cashback = val);
          }),
        ],
      ),
    );
  }

  /// 🔹 Helper function for switches with icon + title
  Widget buildSwitchTile(
      IconData icon, String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      secondary: Icon(icon, color: Colors.blue),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
      value: value,
      activeColor: Colors.blue,
      onChanged: onChanged,
    );
  }
}
