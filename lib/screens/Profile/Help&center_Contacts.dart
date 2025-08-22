import 'package:flutter/material.dart';

class HelpCenterContacts extends StatefulWidget {
  const HelpCenterContacts({Key? key}) : super(key: key);

  @override
  _HelpCenterContactsState createState() => _HelpCenterContactsState();
}

class _HelpCenterContactsState extends State<HelpCenterContacts> {
  int selectedTab = 1; // default Contact Us tab

  List<Map<String, dynamic>> contacts = [
    {"icon": Icons.headset_mic, "label": "Customer Service"},
    {"icon": Icons.language, "label": "Website"},
    {"icon": Icons.phone, "label": "Whatsapp"},
    {"icon": Icons.facebook, "label": "Facebook"},
    {"icon": Icons.camera_alt, "label": "Instagram"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(
        children: [
          Expanded(
            child: selectedTab == 1
                ? buildContactList()
                : buildFAQList(), // show based on tab
          ),
        ],
      ),
    );
  }

  // Contact Us section
  Widget buildContactList() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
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
            title: Text(item["label"],
                style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text("Details for ${item["label"]}..."),
              )
            ],
          ),
        );
      },
    );
  }

  // FAQ section (dummy for now)
  Widget buildFAQList() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        ListTile(
          title: Text("How to reset my password?"),
          subtitle: Text("Go to settings → Account → Reset Password."),
        ),
        Divider(),
        ListTile(
          title: Text("How to contact support?"),
          subtitle: Text("Use Contact Us tab to reach us via WhatsApp."),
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
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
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
