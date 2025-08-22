import 'package:flutter/material.dart';
import 'Favarite_Doctor.dart';
import '../HOME/Home.dart'; // Doctor model
import 'Rating_doctor.dart';
import 'Female_Doctor.dart';
import 'doctor_info.dart';

class MaleDoctorsScreen extends StatefulWidget {
  final List<Doctor> maleDoctors;

  const MaleDoctorsScreen({Key? key, required this.maleDoctors}) : super(key: key);

  @override
  _MaleDoctorsScreenState createState() => _MaleDoctorsScreenState();
}

class _MaleDoctorsScreenState extends State<MaleDoctorsScreen> {
  late List<Doctor> filteredDoctors;

  @override
  void initState() {
    super.initState();
    filteredDoctors = widget.maleDoctors;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: Text("Male Doctors", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Horizontal Sort / Filter Bar
          Padding(
            padding: const EdgeInsets.all(2.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    "Sort by",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 8),

                  // Sort A->Z Button
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        filteredDoctors.sort((a, b) => a.name.compareTo(b.name));
                      });
                    },
                    icon: Icon(Icons.sort_by_alpha, color: Colors.white),
                    label: Text("A → Z"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),

                  // ⭐ Rating Doctors Screen
                  IconButton(
                    icon: Icon(Icons.star, color: Colors.blue),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              RatingScreen(doctors: filteredDoctors),
                        ),
                      );
                    },
                  ),

                  // ❤️ Favorite Doctors Screen
                  IconButton(
                    icon: Icon(Icons.favorite, color: Colors.blue),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Favorite_DoctorScreen(
                            doctors: filteredDoctors
                                .where((doc) => doc.isFavorite)
                                .toList(),
                          ),
                        ),
                      );
                    },
                  ),

                  // 👨 Male Doctors Screen
                  IconButton(
                    icon: Icon(Icons.male, color: Colors.blue),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MaleDoctorsScreen(
                            maleDoctors: filteredDoctors
                                .where((doc) => doc.gender == "Male")
                                .toList(),
                          ),
                        ),
                      );
                    },
                  ),

                  // 👩 Female Doctors Screen
                  IconButton(
                    icon: Icon(Icons.female, color: Colors.blue),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FemaleDoctorsScreen(
                            femaleDoctors: filteredDoctors
                                .where((doc) => doc.gender == "Female")
                                .toList(),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // Doctor List
          Expanded(
            child: filteredDoctors.isEmpty
                ? Center(child: Text("No Male Doctors Found"))
                : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                final doc = filteredDoctors[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Doctor Info Container
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundImage: AssetImage(doc.image),
                                    radius: 25,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          doc.name,
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blue),
                                        ),
                                        Text(
                                          doc.specialty,
                                          style: TextStyle(color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // Info Button
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DoctorInfoScreen(doctor: doc),
                                        ),
                                      );
                                    },
                                    icon: Icon(Icons.info,
                                        color: Colors.white, size: 16),
                                    label: Text("Info"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),

                                  // Icons on right
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(Icons.calendar_today,
                                            color: Colors.blue),
                                        onPressed: () {},
                                      ),
                                      IconButton(
                                        icon:
                                        Icon(Icons.help_outline, color: Colors.blue),
                                        onPressed: () {},
                                      ),
                                      IconButton(
                                        icon:
                                        Icon(Icons.info_outline, color: Colors.blue),
                                        onPressed: () {},
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          doc.isFavorite
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: Colors.blue,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            doc.isFavorite = !doc.isFavorite;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),

                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: ''),
        ],
      ),
    );
  }
}
