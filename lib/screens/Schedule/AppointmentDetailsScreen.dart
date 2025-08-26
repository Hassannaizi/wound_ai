import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';
import '../HOME/Home.dart';
import 'AllDoctor_Appointment.dart';

class AppointmentDetailsScreen extends StatelessWidget {
  final Doctor doctor;
  final Map<String, dynamic> appointmentData;

  const AppointmentDetailsScreen({
    Key? key,
    required this.doctor,
    required this.appointmentData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);

    String patientType = appointmentData['patientType'] ?? '';
    String name = appointmentData['name'] ?? '';
    String age = appointmentData['age'] ?? '';
    String gender = appointmentData['gender'] ?? '';
    String problem = appointmentData['problem'] ?? '';
    DateTime? date = appointmentData['date'];
    String time = appointmentData['time'] ?? '';

    String formattedDate = date != null
        ? "${date.day}-${date.month}-${date.year}"
        : locale.text('date_not_selected');

    Widget buildRow(String label, String value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          locale.text('your_appointment'), // ✅ localized
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.blue),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Doctor Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(doctor.image),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Dr. ${doctor.name}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                doctor.specialty,
                                style: const TextStyle(fontSize: 14, color: Colors.black87),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.orange, size: 18),
                            const SizedBox(width: 4),
                            Text("${doctor.rating ?? '5'}"),
                            const SizedBox(width: 16),
                            const Icon(Icons.people, color: Colors.green, size: 18),
                            const SizedBox(width: 4),
                            const Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.help_outline, color: Colors.blue),
                              tooltip: locale.text('info'), // ✅ localized
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.favorite_border, color: Colors.red),
                              tooltip: locale.text('favorite'), // ✅ localized
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- Appointment Details
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(color: Colors.blue, thickness: 2),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      locale.text('month_year'), // ✅ localized
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  buildRow(locale.text('date_time'), "$formattedDate, $time"), // ✅ localized

                  const Divider(color: Colors.blue, thickness: 2),
                  const SizedBox(height: 8),

                  buildRow(locale.text('booking_for'), patientType), // ✅ localized
                  buildRow(locale.text('full_name'), name), // ✅ localized
                  buildRow(locale.text('age'), age), // ✅ localized
                  buildRow(locale.text('gender'), gender), // ✅ localized

                  const Divider(color: Colors.blue, thickness: 2),

                  Text(locale.text('problem'), style: const TextStyle(fontWeight: FontWeight.bold)), // ✅ localized
                  const SizedBox(height: 4),
                  Text(problem, style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
