import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';


class PaymentScreen extends StatelessWidget {
  final double amount;
  final String doctorName;
  final String specialty;
  final int rating;
  final int reviews;
  final String date;
  final String time;
  final String duration;
  final String bookingFor;
  final String paymentMethod;

  const PaymentScreen({
    super.key,
    required this.amount,
    required this.doctorName,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.date,
    required this.time,
    required this.duration,
    required this.bookingFor,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LocalizationService>(context);

    return Scaffold(
      body: Column(
        children: [
          // Blue top section with amount
          Container(
            width: double.infinity,
            color: Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      lang.text("payment_title") ?? "Payment",
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "\$${amount.toStringAsFixed(2)}",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),

          // Doctor Info Card
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.purple.shade200,
                    child: const Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctorName,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          specialty,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text("$rating",
                                style: const TextStyle(fontSize: 12)),
                            const SizedBox(width: 8),
                            Icon(Icons.comment, color: Colors.grey, size: 16),
                            const SizedBox(width: 4),
                            Text("$reviews",
                                style: const TextStyle(fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                  const Icon(Icons.verified, color: Colors.blue),
                ],
              ),
            ),
          ),

          // Details Section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView(
                children: [
                  _buildDetailRow(lang.text("date_hour") ?? "Date / Hour", "$date / $time"),
                  _buildDetailRow(lang.text("duration") ?? "Duration", duration),
                  _buildDetailRow(lang.text("booking_for") ?? "Booking for", bookingFor),
                  const Divider(),
                  _buildDetailRow(lang.text("amount") ?? "Amount", "\$${amount.toStringAsFixed(2)}"),
                  _buildDetailRow(lang.text("total") ?? "Total", "\$${amount.toStringAsFixed(2)}"),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(lang.text("payment_method") ?? "Payment Method",
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          Text(paymentMethod,
                              style: const TextStyle(color: Colors.blue)),
                          const SizedBox(width: 8),
                          TextButton(
                              onPressed: () {}, child: Text(lang.text("change") ?? "Change"))
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Pay Now Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return PaymentSuccessPopup(
                        doctorName: doctorName,
                        date: date,
                        time: time,
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  lang.text("pay_now") ?? "Pay Now",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title), Text(value)],
      ),
    );
  }
}

// ==========================
// Payment Success Popup
// ==========================
class PaymentSuccessPopup extends StatelessWidget {
  final String doctorName;
  final String date;
  final String time;

  const PaymentSuccessPopup({
    super.key,
    required this.doctorName,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LocalizationService>(context);

    final screenHeight = MediaQuery.of(context).size.height;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: screenHeight * 0.8),
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Icon(Icons.check_circle, color: Colors.white, size: 80),
                const SizedBox(height: 16),
                Text(
                  lang.text("congratulations") ?? "Congratulations",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  lang.text("payment_successful") ?? "Payment is Successful",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        lang.text("appointment_booked") ??
                            "You have successfully booked an appointment with",
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        doctorName,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.calendar_today,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(date, style: const TextStyle(color: Colors.white)),
                          const SizedBox(width: 16),
                          const Icon(Icons.access_time,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(time, style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  onPressed: () => Navigator.pop(context),
                  child: Text(lang.text("back") ?? "Back"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
