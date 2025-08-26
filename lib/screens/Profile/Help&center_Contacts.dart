import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';


class HelpCenterContacts extends StatefulWidget {
  const HelpCenterContacts({Key? key}) : super(key: key);

  @override
  _HelpCenterContactsState createState() => _HelpCenterContactsState();
}

class _HelpCenterContactsState extends State<HelpCenterContacts> {
  int selectedTab = 1; // default Contact Us tab

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context, listen: false);

    List<Map<String, dynamic>> contacts = [
      {"icon": Icons.headset_mic, "label": locale.text("customer_service")},
      {"icon": Icons.language, "label": locale.text("website")},
      {"icon": Icons.phone, "label": locale.text("whatsapp")},
      {"icon": Icons.facebook, "label": locale.text("facebook")},
      {"icon": Icons.camera_alt, "label": locale.text("instagram")},
    ];

    return Scaffold(
      body: Column(
        children: [
          // Tabs row
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildTab(locale.text("contact_us"), 1),
                const SizedBox(width: 12),
                buildTab(locale.text("faq"), 2),
              ],
            ),
          ),

          // Main content
          Expanded(
            child: selectedTab == 1
                ? buildContactList(contacts, locale)
                : buildFAQList(locale),
          ),
        ],
      ),
    );
  }

  // Contact Us section
  Widget buildContactList(List<Map<String, dynamic>> contacts, LocalizationService locale) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        var item = contacts[index];
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Icon(item["icon"], color: Colors.blue),
            ),
            title: Text(item["label"], style: const TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text("${locale.text("details_for")} ${item["label"]}..."),
              )
            ],
          ),
        );
      },
    );
  }

  // FAQ section
  Widget buildFAQList(LocalizationService locale) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          title: Text(locale.text("faq_reset_password")),
          subtitle: Text(locale.text("faq_reset_password_desc")),
        ),
        const Divider(),
        ListTile(
          title: Text(locale.text("faq_contact_support")),
          subtitle: Text(locale.text("faq_contact_support_desc")),
        ),
      ],
    );
  }

  // Tabs
  Widget buildTab(String title, int index) {
    bool active = selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.red : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.red),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: active ? Colors.white : Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
