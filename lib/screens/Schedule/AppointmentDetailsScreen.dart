import 'package:flutter/material.dart';
import 'AllDoctor_Appointment.dart';
import '../HOME/Home.dart';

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
    String patientType = appointmentData['patientType'] ?? '';
    String name = appointmentData['name'] ?? '';
    String age = appointmentData['age'] ?? '';
    String gender = appointmentData['gender'] ?? '';
    String problem = appointmentData['problem'] ?? '';
    DateTime? date = appointmentData['date'];
    String time = appointmentData['time'] ?? '';

    String formattedDate = date != null
        ? "${date.day}-${date.month}-${date.year}"
        : "Date not selected";

    Widget buildRow(String label, String value) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(value),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Your Appointment",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.blue),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Doctor Container (unchanged)
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,3))],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(doctor.image),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(12),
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
                              SizedBox(height: 4),
                              Text(
                                doctor.specialty,
                                style: TextStyle(fontSize: 14, color: Colors.black87),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.orange, size: 18),
                            SizedBox(width: 4),
                            Text("${doctor.rating ?? '5'}"),
                            SizedBox(width: 16),
                            Icon(Icons.people, color: Colors.green, size: 18),
                            SizedBox(width: 4),
                            //  Text("${doctor.patients ?? '60'}"),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.help_outline, color: Colors.blue),
                              tooltip: "Info",
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.favorite_border, color: Colors.red),
                              tooltip: "Favorite",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),



            // --- Appointment Details Container

            Container(

              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date & Time
                  Divider(color: Colors.blue, thickness: 2),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Month & Year",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  buildRow("Date & Time", "$formattedDate, $time"),

                  Divider(color: Colors.blue, thickness: 2),

                 
                  SizedBox(height: 8),

                  // Booking for
                  buildRow("Booking for", patientType),

                  // Patient info
                  buildRow("Full Name", name),
                  buildRow("Age", age),
                  buildRow("Gender", gender),
                  Divider(color: Colors.blue, thickness: 2),

                  // Problem description
                  Text("Problem", style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(problem, style: TextStyle(fontSize: 14)),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
