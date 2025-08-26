import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';
import 'Add_Payments.dart';


class AddCardScreen extends StatelessWidget {
  const AddCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.text('add_card_title'),
          style: const TextStyle(color: Colors.blue),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Card Image
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Icon(Icons.credit_card, size: 80, color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),

            // Card Number
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: locale.text('card_number'),
                hintText: locale.text('card_number_hint'),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Card Holder Name
            TextField(
              decoration: InputDecoration(
                labelText: locale.text('card_holder_name'),
                hintText: locale.text('card_holder_name_hint'),
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Expiry and CVV
            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.datetime,
                    decoration: InputDecoration(
                      labelText: locale.text('expiry_date'),
                      hintText: locale.text('expiry_date_hint'),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: locale.text('cvv'),
                      hintText: locale.text('cvv_hint'),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentScreen(
                        amount: 100.0,
                        doctorName: "Dr. Olivia Turner, M.D.",
                        specialty: "Dermato-Endocrinology",
                        rating: 5,
                        reviews: 60,
                        date: "Month 24, Year",
                        time: "10:00 AM",
                        duration: "30 minutes",
                        bookingFor: "Another Person",
                        paymentMethod: "Card",
                      ),
                    ),
                  );
                },
                child: Text(locale.text('save_card')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
