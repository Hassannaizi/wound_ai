import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../HOME/Home.dart';
import '../Notification_chat/Chat.dart';
import '../Profile/Profile.dart';
import 'AllDoctor_Appointment.dart';
import 'Canceled_Screen.dart';
import 'Doctor_profile.dart'; // Doctor model
import 'UPcomeing_Appointment.dart';
import '../../Language/localization_service.dart';

class CanceledAppointmentScreen extends StatefulWidget {
  final List<Doctor> doctors;
  const CanceledAppointmentScreen({required this.doctors, Key? key})
      : super(key: key);

  @override
  State<CanceledAppointmentScreen> createState() =>
      _CanceledAppointmentScreenState();
}

class _CanceledAppointmentScreenState extends State<CanceledAppointmentScreen> {
  int selectedDoctorIndex = 0;
  int selectedTab = 2; // Default: canceled

  @override
  Widget build(BuildContext context) {
    final doctors = widget.doctors;
    final locale = Provider.of<LocalizationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.text('canceled_appointments')), // ✅ localized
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
                buildTabButton(locale.text('completed'), 0),
                buildTabButton(locale.text('upcoming'), 1),
                buildTabButton(locale.text('canceled'), 2),
              ],
            ),
          ),

          // 👉 List of canceled appointments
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(radius: 35, backgroundImage: AssetImage(doc.image)),
                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doc.name,
                                style: const TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                            const SizedBox(height: 4),
                            Text(doc.specialty,
                                style: const TextStyle(
                                    color: Colors.black87, fontSize: 14)),
                            const SizedBox(height: 8),
                            Row(
                              children: const [
                                Icon(Icons.star,
                                    color: Colors.orange, size: 20),
                                SizedBox(width: 4),
                                Text("4.8",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500)),
                                Spacer(),
                                Icon(Icons.favorite_border,
                                    color: Colors.blue),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // ✅ Cancel Button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => CancelAppointmentScreen(doctor: doc),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  locale.text('cancel'), // ✅ localized
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 0,
        onTap: (index) {
          final int safeIndex =
          doctors.isNotEmpty ? selectedDoctorIndex.clamp(0, doctors.length - 1) : 0;

          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => DoctorDashboard()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ChatScreen(
                  doctorName: doctors[safeIndex].name,
                  doctorImage: doctors[safeIndex].image,
                ),
              ),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  doctorName: doctors[safeIndex].name,
                  doctorImage: doctors[safeIndex].image,
                ),
              ),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => CalendarScreen(
                  doctor: doctors[safeIndex],
                ),
              ),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home), label: locale.text('home')), // ✅
          BottomNavigationBarItem(
              icon: const Icon(Icons.chat_bubble_outline), label: locale.text('chat')), // ✅
          BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline), label: locale.text('profile')), // ✅
          BottomNavigationBarItem(
              icon: const Icon(Icons.calendar_today_outlined), label: locale.text('calendar')), // ✅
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

          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => DoctorScreen(doctors: widget.doctors),
              ),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => UpcomingAppointmentScreen(doctors: widget.doctors),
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
