import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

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
          "Privacy Policy",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Privacy Policy Heading
            const Text(
              "Privacy Policy",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            // Last Updated
            const Text(
              "Last update: 14/08/2024",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 15),

            // First Paragraph in Container
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                    "Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. "
                    "Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam. "
                    "Fusce a scelerisque neque, sed accumsan metus.\n\n"
                    "Nunc auctor tortor in dolor luctus, quis euismod urna tincidunt. "
                    "Aenean arcu metus, bibendum at rhoncus at, volutpat ut lacus. "
                    "Morbi pellentesque malesuada eros semper ultrices. "
                    "Vestibulum lobortis enim vel neque auctor, a ultrices ex placerat. "
                    "Mauris ut lacinia justo, sed suscipit tortor. Nam egestas nulla posuere neque tincidunt porta.",
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
            ),

            const SizedBox(height: 20),

            // Terms & Conditions Heading
            const Text(
              "Terms & Conditions",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Multiple paragraphs
            const Text(
              "Ut lacinia justo sit amet lorem sodales accumsan. "
                  "Proin malesuada eleifend fermentum. Donec condimentum, "
                  "nunc at rhoncus faucibus, ex nisi laoreet ipsum, "
                  "eu pharetra eros est vitae orci.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),

            const SizedBox(height: 10),

            const Text(
              "Morbi quis rhoncus mi. Nullam lacinia ornare accumsan. "
                  "Duis laoreet, ex eget rutrum pharetra, lectus nisl posuere risus, "
                  "vel facilisis nisi tellus ac turpis.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),

            const SizedBox(height: 10),

            const Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                  "Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. "
                  "Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.",
              style: TextStyle(fontSize: 15, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
