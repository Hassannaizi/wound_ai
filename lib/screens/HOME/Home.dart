import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wound_buddy_new/Language/localization_service.dart';

import '../Schedule/AllDoctor_Appointment.dart';
import '../Favatrit_Doctor/_Doctor.dart';
import '../Notification_chat/Chat.dart';
import '../Schedule/Doctor_profile.dart';
import '../Notification_chat/Notification.dart';
import '../Profile/Profile.dart';
import '../Profile/Setting.dart';

class Doctor {
  final String name;
  final String specialty;
  final String image;
  final double rating;
  final int reviews;
  final List<Map<String, String>> appointments;
  bool isFavorite;
  final String gender;

  Doctor({
    required this.name,
    required this.specialty,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.appointments,
    required this.gender,
    this.isFavorite = false,
  });
}

class DoctorDashboard extends StatefulWidget {
  @override
  _DoctorDashboardState createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  int selectedDateIndex = 2;
  int selectedDoctorIndex = 0;
  String searchQuery = "";

  List<int> dates = [9, 10, 11, 12, 13, 14];

  List<Doctor> doctors = [
    Doctor(
      name: 'Dr. Olivia Turner, M.D.',
      specialty: 'Dermato-Endocrinology',
      image: 'assets/doc1.jpg',
      rating: 5,
      reviews: 60,
      gender: "Female",
      appointments: [
        {'time': '9 AM', 'description': 'Treatment and prevention of skin and photodermatitis.'},
        {'time': '11 AM', 'description': 'Dermato-Endocrinology'},
      ],
    ),
    Doctor(
      name: 'Dr. Alexander Bennett, Ph.D.',
      specialty: 'Dermato-Genetics',
      image: 'assets/doc2.jpg',
      rating: 4.5,
      reviews: 40,
      gender: "Male",
      appointments: [
        {'time': '10 AM', 'description': 'Genetic skin analysis.'},
      ],
    ),
    Doctor(
      name: 'Dr. Sophia Martinez, Ph.D.',
      specialty: 'Cosmetic Bioengineering',
      image: 'assets/doc3.jpg',
      rating: 5,
      reviews: 150,
      gender: "Female",
      appointments: [
        {'time': '1 PM', 'description': 'Cosmetic skin treatment consultation.'},
      ],
    ),
    Doctor(
      name: 'Dr. Michael Davidson, M.D.',
      specialty: 'Nano-Dermatology',
      image: 'assets/doc4.jpg',
      rating: 4.8,
      reviews: 90,
      gender: "Male",
      appointments: [
        {'time': '2 PM', 'description': 'Nano-therapy session.'},
      ],
    ),
  ];

  // Helper method to get localized day names
  List<String> _getLocalizedDays(BuildContext context) {
    final localization = Provider.of<LocalizationService>(context, listen: false);
    return [
      localization.text('mon'),
      localization.text('tue'),
      localization.text('wed'),
      localization.text('thu'),
      localization.text('fri'),
      localization.text('sat'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final localization = Provider.of<LocalizationService>(context);
    final days = _getLocalizedDays(context); // Get localized day names

    // ✅ Filter doctors by search
    List<Doctor> filteredDoctors = doctors
        .where((doc) => doc.name.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    Doctor selectedDoctor = filteredDoctors.isNotEmpty
        ? filteredDoctors[selectedDoctorIndex.clamp(0, filteredDoctors.length - 1)]
        : doctors[0];

    return Scaffold(
      backgroundColor: Color(0xFFE6E9FF),
      body: SafeArea(
        child: Column(
          children: [
            // Top profile
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: AssetImage('assets/profile.jpg'),
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(localization.text('welcome_back'), style: TextStyle(color: Colors.black54)),
                          Text('John Doe', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.notifications_none, color: Colors.black54),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NotificationScreen(doctors: doctors),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings, color: Colors.black54),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SettingsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Doctors / Favorite / Search
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DoctorScreen(doctors: doctors)),
                      );
                    },
                    child: _iconTextButton(Icons.medical_services, localization.text('doctors')),
                  ),
                  SizedBox(width: 15),

                  // Favorite Button
                  GestureDetector(
                    onTap: () {
                      List<Doctor> favorites = doctors.where((doc) => doc.isFavorite).toList();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FavoriteDoctorScreen(favoriteDoctors: favorites),
                        ),
                      );
                    },
                    child: _iconTextButton(Icons.favorite, localization.text('favorite')),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                          selectedDoctorIndex = 0;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: localization.text('search_doctors'),
                        prefixIcon: Icon(Icons.search, size: 20),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Horizontal date selector
            Container(
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: days.length,
                itemBuilder: (context, index) {
                  bool selected = index == selectedDateIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDateIndex = index;
                      });
                    },
                    child: Container(
                      width: 50,
                      margin: EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: selected ? Colors.blue : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(dates[index].toString(),
                              style: TextStyle(color: selected ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          Text(days[index], // Use localized day name
                              style: TextStyle(color: selected ? Colors.white : Colors.black54, fontSize: 12)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // Appointment container
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: filteredDoctors.isNotEmpty
                    ? Column(
                  children: [
                    Text('${dates[selectedDateIndex]} ${days[selectedDateIndex]} - ${localization.text('today')}',
                        style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    ...selectedDoctor.appointments.map((appointment) {
                      return _appointmentItemWithTick(
                        appointment['time']!,
                        selectedDoctor.name,
                        appointment['description']!,
                      );
                    }).toList(),
                  ],
                )
                    : Center(child: Text(localization.text('no_doctors_found'), style: TextStyle(color: Colors.black54))),
              ),
            ),

            SizedBox(height: 10),

            // Doctor list
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: filteredDoctors.length,
                itemBuilder: (context, index) {
                  Doctor doctor = filteredDoctors[index];
                  return _doctorCard(
                    doctor,
                    index,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 0,
        onTap: (index) {
          final int safeIndex = doctors.isNotEmpty ? selectedDoctorIndex.clamp(0, doctors.length - 1) : 0;

          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => DoctorDashboard(),
              ),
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
                  doctor: filteredDoctors.isNotEmpty
                      ? filteredDoctors[selectedDoctorIndex.clamp(0, filteredDoctors.length - 1)]
                      : doctors[0],
                ),
              ),
            );
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: localization.text('home')),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: localization.text('chat')),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: localization.text('profile')),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: localization.text('calendar')),
        ],
      ),
    );
  }

  Widget _iconTextButton(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 22),
        SizedBox(height: 2),
        Text(text, style: TextStyle(color: Colors.blue, fontSize: 11)),
      ],
    );
  }

  Widget _appointmentItemWithTick(String time, String doctor, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 60,
            child: Text(time, style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.blue.shade100, borderRadius: BorderRadius.circular(15)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor, style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                  Text(description, style: TextStyle(color: Colors.black54, fontSize: 12)),
                ],
              ),
            ),
          ),
          SizedBox(width: 10),
          Icon(Icons.check_circle, color: Colors.green),
          SizedBox(width: 5),
          Icon(Icons.cancel, color: Colors.blue),
        ],
      ),
    );
  }

  Widget _doctorCard(Doctor doctor, int index) {
    bool selected = index == selectedDoctorIndex;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDoctorIndex = index;
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? Colors.blue.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: selected ? Border.all(color: Colors.blue, width: 1.5) : null,
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 25, backgroundImage: AssetImage(doctor.image)),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor.name, style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                  Text(doctor.specialty, style: TextStyle(color: Colors.black54, fontSize: 12)),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: Colors.yellow.shade700),
                      SizedBox(width: 2),
                      Text(doctor.rating.toString(), style: TextStyle(fontSize: 12)),
                      SizedBox(width: 10),
                      Icon(Icons.comment, size: 14, color: Colors.blue),
                      SizedBox(width: 2),
                      Text(doctor.reviews.toString(), style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.help_outline, color: Colors.blue),
            SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                setState(() {
                  doctor.isFavorite = !doctor.isFavorite;
                });
              },
              child: Icon(
                doctor.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: doctor.isFavorite ? Colors.blue : Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}