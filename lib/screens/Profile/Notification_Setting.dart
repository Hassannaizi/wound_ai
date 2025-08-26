import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Language/localization_service.dart';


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
    final locale = Provider.of<LocalizationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.text("notification_settings"),
          style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.blue),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              locale.text("general_notification"),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),

          buildSwitchTile(Icons.notifications, locale.text("general_notification"),
              generalNotification, (val) {
                setState(() => generalNotification = val);
              }),

          buildSwitchTile(Icons.volume_up, locale.text("sound"), sound, (val) {
            setState(() => sound = val);
          }),

          buildSwitchTile(Icons.call, locale.text("sound_call"), soundCall, (val) {
            setState(() => soundCall = val);
          }),

          buildSwitchTile(Icons.vibration, locale.text("vibrate"), vibrate, (val) {
            setState(() => vibrate = val);
          }),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              locale.text("special_offers"),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),

          buildSwitchTile(Icons.local_offer, locale.text("promo_discount"),
              promoDiscount, (val) {
                setState(() => promoDiscount = val);
              }),

          buildSwitchTile(Icons.account_balance_wallet, locale.text("payments"),
              payments, (val) {
                setState(() => payments = val);
              }),

          buildSwitchTile(Icons.card_giftcard, locale.text("cashback"), cashback,
                  (val) {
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
