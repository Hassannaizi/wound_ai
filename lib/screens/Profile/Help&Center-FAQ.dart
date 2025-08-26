import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';
import 'Help&center_Contacts.dart';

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
    final locale = Provider.of<LocalizationService>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(locale.text('help_center')),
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
                Text(
                  locale.text('help_search_title'),
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: locale.text('help_search_hint'),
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

          // ✅ Tabs (FAQ, Contact Us)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildTab(locale.text('help_tab_faq'), 0),
              const SizedBox(width: 10),
              buildTab(locale.text('help_tab_contact'), 1),
            ],
          ),

          const SizedBox(height: 10),

          // ✅ Show FAQ or ContactUs
          Expanded(
            child: selectedTab == 0
                ? buildFAQSection(locale)
                : const HelpCenterContacts(),
          ),
        ],
      ),
    );
  }

  // ✅ FAQ Section
  Widget buildFAQSection(LocalizationService locale) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // ✅ Chips (Popular, General, Services)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(child: buildChip(locale.text('help_category_popular'), 0)),
              const SizedBox(width: 8),
              Expanded(child: buildChip(locale.text('help_category_general'), 1)),
              const SizedBox(width: 8),
              Expanded(child: buildChip(locale.text('help_category_services'), 2)),
            ],
          ),

          const SizedBox(height: 12),

          // ✅ FAQ List
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    title: Text(locale.text('help_faq_question')),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(locale.text('help_faq_answer')),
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
