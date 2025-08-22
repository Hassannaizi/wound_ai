import 'package:flutter/material.dart';

import 'Add_Card.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({Key? key}) : super(key: key);

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String? _selectedMethod = "card"; // default selection

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Payment Method",
          style: TextStyle(color: Colors.blue),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Credit & Debit Card Section
            const Text(
              "Credit & Debit Card",
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 12),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ListTile(
                leading: const Icon(Icons.credit_card, color: Colors.blue, size: 28),
                title: const Text(
                  "Add New Card",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                trailing: Radio<String>(
                  value: "card",
                  groupValue: _selectedMethod,
                  onChanged: (value) {
                    setState(() => _selectedMethod = value);
                    // Navigate to Add Card screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddCardScreen(),
                      ),
                    );
                  },
                  activeColor: Colors.blue,
                ),
                onTap: () {
                  setState(() => _selectedMethod = "card");
                  // Navigate to Add Card screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddCardScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // More Payment Options
            const Text(
              "More Payment Options",
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 12),

            // Apple Pay
            _buildPaymentOption(
              icon: Icons.phone_iphone,
              title: "Apple Pay",
              value: "apple",
            ),
            const SizedBox(height: 12),

            // PayPal
            _buildPaymentOption(
              icon: Icons.account_balance_wallet,
              title: "PayPal",
              value: "paypal",
            ),
            const SizedBox(height: 12),

            // Google Pay
            _buildPaymentOption(
              icon: Icons.android,
              title: "Google Pay",
              value: "google",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue, size: 28),
        title: Text(title, style: const TextStyle(fontSize: 16, color: Colors.blue)),
        trailing: Radio<String>(
          value: value,
          groupValue: _selectedMethod,
          onChanged: (val) {
            setState(() => _selectedMethod = val);
          },
          activeColor: Colors.blue,
        ),
        onTap: () {
          setState(() => _selectedMethod = value);
        },
      ),
    );
  }
}
