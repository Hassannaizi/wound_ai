import 'package:flutter/material.dart';
import '../HOME/Home.dart';
import 'AllDoctor_Appointment.dart';
import 'Doctor_profile.dart'; // Doctor model
import 'Canceled-Appointment.dart';

class UpcomingAppointmentScreen extends StatefulWidget {
  final List<Doctor> doctors;
  const UpcomingAppointmentScreen({required this.doctors, Key? key})
      : super(key: key);

  @override
  State<UpcomingAppointmentScreen> createState() =>
      _UpcomingAppointmentScreenState();
}

class _UpcomingAppointmentScreenState
    extends State<UpcomingAppointmentScreen> {
  int selectedTab = 1; // Default: upcoming

  @override
  Widget build(BuildContext context) {
    final doctors = widget.doctors;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Upcoming Appointments"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // 👉 Tabs Row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildTabButton("Completed", 0),
                buildTabButton("Upcoming", 1),
                buildTabButton("Canceled", 2),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final doc = doctors[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔹 Doctor Info
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 35,
                            backgroundImage: AssetImage(doc.image),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doc.name,
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                doc.specialty,
                                style: const TextStyle(
                                    color: Colors.black87, fontSize: 14),
                              ),
                            ],
                          )
                        ],
                      ),

                      const SizedBox(height: 12),

                      // 🔹 Date (left) and Time (right)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.calendar_today,
                                  size: 14, color: Colors.blue),
                              SizedBox(width: 4),
                              Text("Wed, 21 Aug",
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                          Row(
                            children: const [
                              Icon(Icons.access_time,
                                  size: 14, color: Colors.green),
                              SizedBox(width: 4),
                              Text("10:00 AM - 11:00 AM",
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // 🔹 Details (left) and Actions (right)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              // TODO: navigate to details
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              backgroundColor: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text("Details",
                                style: TextStyle(fontSize: 13)),
                          ),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  // TODO: accept logic
                                },
                                icon: const Icon(Icons.check_circle,
                                    color: Colors.green, size: 28),
                              ),
                              IconButton(
                                onPressed: () {
                                  // TODO: cancel logic
                                },
                                icon: const Icon(Icons.cancel,
                                    color: Colors.red, size: 28),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  // 👉 Shared tab button
  Widget buildTabButton(String text, int index) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });

          if (text == "Completed") {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => DoctorScreen(doctors: widget.doctors),
              ),
            );
          } else if (text == "Canceled") {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    CanceledAppointmentScreen(doctors: widget.doctors),
              ),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
