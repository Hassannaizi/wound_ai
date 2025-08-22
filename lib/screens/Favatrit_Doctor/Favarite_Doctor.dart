import 'package:flutter/material.dart';
import 'Favarite_Services.dart';
import 'Female_Doctor.dart';
import '../HOME/Home.dart';
import 'Male_Doctor.dart';
import 'Rating_doctor.dart';
import 'doctor_info.dart'; // Doctor model

class Favorite_DoctorScreen extends StatefulWidget {
  final List<Doctor> doctors;
  Favorite_DoctorScreen({required this.doctors});

  @override
  _FavoriteScreenState createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<Favorite_DoctorScreen> {
  bool showDoctors = true;
  late List<Doctor> filteredDoctors;

  @override
  void initState() {
    super.initState();
    filteredDoctors = widget.doctors;
  }

  @override
  Widget build(BuildContext context) {
    final favoriteDoctors =
    filteredDoctors.where((doc) => doc.isFavorite).toList();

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
          "Favorite",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: Icon(Icons.search, color: Colors.blue), onPressed: () {}),
        ],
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

          // Toggle Buttons (Doctors / Services)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => setState(() => showDoctors = true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      showDoctors ? Colors.blue : Colors.blue.shade100,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child:
                    Text("Doctors", style: TextStyle(color: Colors.white)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Doctor_service(doctors: favoriteDoctors),
                        ),
                      );
                    },
                    child:
                    Text("Services", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),

          // Doctors List
          Expanded(
            child: ListView.builder(
              itemCount: favoriteDoctors.length,
              itemBuilder: (context, index) {
                final doc = favoriteDoctors[index];
                return Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Professional Doctor Label
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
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

                        SizedBox(height: 12),

                        // Doctor Info Container
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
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
                              IconButton(
                                icon: Icon(
                                  doc.isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  setState(() {
                                    doc.isFavorite = !doc.isFavorite;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 12),

                        // Centered Make Appointment Button
                        Center(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                            ),
                            child: Text("Make Appointment"),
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
