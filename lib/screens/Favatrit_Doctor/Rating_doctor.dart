import 'package:flutter/material.dart';
import 'Favarite_Doctor.dart';
import 'Female_Doctor.dart';
import '../HOME/Home.dart'; // Doctor model
import 'Male_Doctor.dart';
import 'doctor_info.dart';

class RatingScreen extends StatefulWidget {
  final List<Doctor> doctors;
  RatingScreen({required this.doctors});

  @override
  _RatingScreenState createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  late List<Doctor> ratedDoctors;
  late List<Doctor> filteredDoctors;

  @override
  void initState() {
    super.initState();
    // Filter only rated doctors
    ratedDoctors = widget.doctors.where((doc) => doc.rating > 0).toList();
    filteredDoctors = List.from(ratedDoctors);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Rating",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
      ),

      // Sort / Filter horizontal bar
      body: Column(
        children: [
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
            child: ListView.builder(
              itemCount: filteredDoctors.length,
              padding: EdgeInsets.all(12),
              itemBuilder: (context, index) {
                final doc = filteredDoctors[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Main Container
                  Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // Top Row: Professional Doctor label + star
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.lightbulb, size: 16, color: Colors.orange),
                                SizedBox(width: 4),
                                Text(
                                  "Professional Doctor",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.star, color: Colors.orange),
                        ],
                      ),

                      SizedBox(height: 12), // spacing after top row

                      // Row with image, name, subtitle
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(doc.image),
                            radius: 30,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doc.name,
                                  style: TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  doc.specialty,
                                  style: TextStyle(color: Colors.black54, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      // Row with Info button and 4 icons
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DoctorInfoScreen(doctor: doc),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              padding: EdgeInsets.symmetric(horizontal: 16),
                            ),
                            child: Text("Info", style: TextStyle(color: Colors.white)),
                          ),

                          SizedBox(width: 8),
                          IconButton(
                            icon: Icon(Icons.calendar_today, color: Colors.blue),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: Icon(Icons.info_outline, color: Colors.blue),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: Icon(Icons.help_outline, color: Colors.blue),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: Icon(Icons.favorite, color: Colors.blue),
                            onPressed: () {},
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
