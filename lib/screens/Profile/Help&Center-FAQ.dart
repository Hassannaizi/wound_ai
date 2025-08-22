import 'package:flutter/material.dart';

import 'Help&center_Contacts.dart';

// Import your HelpCenterContacts screen

class HelpCenterFAQ extends StatefulWidget {
  const HelpCenterFAQ({Key? key}) : super(key: key);
  @override
  _HelpCenterFAQState createState() => _HelpCenterFAQState();
}

class _HelpCenterFAQState extends State<HelpCenterFAQ> {
  int selectedTab = 0; // 0 = FAQ, 1 = Contact Us
  int selectedCategory = 0; // 0 = Popular, 1 = General, 2 = Services

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Help Center"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ✅ Blue Container (title + search)
          Container(
            color: Colors.blue,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text("How Can We Help You?",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Search...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ✅ Tabs moved outside blue container
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildTab("FAQ", 0),
              const SizedBox(width: 10),
              buildTab("Contact Us", 1),
            ],
          ),

          const SizedBox(height: 10),

          // ✅ Show FAQ or ContactUs
          Expanded(
            child: selectedTab == 0
                ? buildFAQSection()
                : const HelpCenterContacts(),
          ),
        ],
      ),
    );
  }

  // ✅ FAQ Section
  Widget buildFAQSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Sub categories (fix overflow with Wrap)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: buildChip("Popular Topic", 0)),
              SizedBox(width: 8),
              Expanded(child: buildChip("General", 1)),
              SizedBox(width: 8),
              Expanded(child: buildChip("Services", 2)),
            ],
          ),

          const SizedBox(height: 12),

          // FAQ List
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    title: const Text("Lorem ipsum dolor sit amet?"),
                    children: const [
                      Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                              "Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. "
                              "Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.",
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Tabs (FAQ, Contact Us)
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
          color: active ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(25),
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

  // ✅ Chips (Popular, General, Services)
  Widget buildChip(String text, int index) {
    bool selected = selectedCategory == index;
    return ChoiceChip(
      label: Text(text),
      selected: selected,
      onSelected: (_) {
        setState(() {
          selectedCategory = index;
        });
      },
      selectedColor: Colors.blue,
      labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
    );
  }
}
