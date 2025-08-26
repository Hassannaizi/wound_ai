import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../HOME/Home.dart';
import '../Notification_chat/Chat.dart';
import '../Profile/Profile.dart';
import 'Canceled-Appointment.dart';
import 'Riews.dart';
import 'UPcomeing_Appointment.dart';
import 'Doctor_profile.dart';
import '../../Language/localization_service.dart';

class DoctorScreen extends StatefulWidget {
  final List<Doctor> doctors;
  const DoctorScreen({required this.doctors, Key? key}) : super(key: key);

  @override
  State<DoctorScreen> createState() => _DoctorScreenState();
}

class _DoctorScreenState extends State<DoctorScreen> {
  int selectedTab = 0; // 0=Completed, 1=Upcoming, 2=Canceled
  int selectedDoctorIndex = 0;

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);
    final doctors = widget.doctors;

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.text('doctor_screen_title')),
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
                buildTabButton(locale.text('doctor_tab_completed'), 0),
                buildTabButton(locale.text('doctor_tab_upcoming'), 1),
                buildTabButton(locale.text('doctor_tab_canceled'), 2),
              ],
            ),
          ),

          // 👉 Show Completed Doctors here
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
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage(doc.image),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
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
                                color: Colors.black87,
                                fontSize: 14,
                              ),
                            ),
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
                                Icon(Icons.favorite_border, color: Colors.blue),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(locale.text('doctor_rebook')),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => AddReviewScreen(
                                            doctor: doc,
                                          ),
                                        ),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(color: Colors.blue),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      locale.text('doctor_add_review'),
                                      style: const TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                ),
                              ],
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

      // 👉 Bottom Navigation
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
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: locale.text('nav_home')),
          BottomNavigationBarItem(icon: const Icon(Icons.chat_bubble_outline), label: locale.text('nav_chat')),
          BottomNavigationBarItem(icon: const Icon(Icons.person_outline), label: locale.text('nav_profile')),
          BottomNavigationBarItem(icon: const Icon(Icons.calendar_today_outlined), label: locale.text('nav_calendar')),
        ],
      ),
    );
  }

  // 👉 Tab Button
  Widget buildTabButton(String text, int index) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });

          // Navigate if Upcoming or Canceled
          if (text == context.read<LocalizationService>().text('doctor_tab_upcoming')) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UpcomingAppointmentScreen(doctors: widget.doctors),
              ),
            );
          } else if (text == context.read<LocalizationService>().text('doctor_tab_canceled')) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CanceledAppointmentScreen(doctors: widget.doctors),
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
