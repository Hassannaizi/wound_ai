import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Language/localization_service.dart';
import 'Favarite_Doctor.dart';
import '../HOME/Home.dart';
import 'Female_Doctor.dart';
import 'Male_Doctor.dart';
import 'Rating_doctor.dart';

class Doctor_service extends StatefulWidget {
  final List<Doctor> doctors;
  Doctor_service({Key? key, required this.doctors}) : super(key: key);

  @override
  _DoctorServiceState createState() => _DoctorServiceState();
}

class _DoctorServiceState extends State<Doctor_service> {
  bool showDoctors = true;
  late List<Doctor> filteredDoctors;

  @override
  void initState() {
    super.initState();
    filteredDoctors = widget.doctors;
  }

  String selectedService = "Dermato-Endocrinology";
  String selectedEndService = "Cosmetic Bioengineering";

  @override
  Widget build(BuildContext context) {
    final loc = Provider.of<LocalizationService>(context);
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
          loc.text('services'), // localized title
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: Icon(Icons.search, color: Colors.blue), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Horizontal Sort / Filter Bar
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Text(
                      loc.text('sort_by'),
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          filteredDoctors.sort((a, b) => a.name.compareTo(b.name));
                        });
                      },
                      icon: Icon(Icons.sort_by_alpha, color: Colors.white),
                      label: Text(loc.text('sort_a_z')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    IconButton(
                      icon: Icon(Icons.star, color: Colors.blue),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RatingScreen(doctors: filteredDoctors),
                          ),
                        );
                      },
                    ),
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

            // Toggle Buttons: Doctor / Service + Top Dropdown
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Favorite_DoctorScreen(doctors: filteredDoctors),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(loc.text('doctors_title'),
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade100,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(loc.text('services'),
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),

                  // Top Dropdown
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: DropdownButton<String>(
                      value: selectedService,
                      isExpanded: true,
                      dropdownColor: Colors.blue,
                      underline: SizedBox(),
                      icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                      style: TextStyle(color: Colors.white),
                      items: <String>[
                        "Dermato-Endocrinology",
                        "Cosmetic Bioengineering",
                        "Dermato-Genetics",
                        "Solar Dermatology",
                      ].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          if (newValue != null) selectedService = newValue;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Grey Container with Lorem Ipsum
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  loc.text('service_description'), // add key
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),

            // Curved Container with Looking Doctors
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    loc.text('looking_doctors'), // add key
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ),
            ),

            // Bottom Dropdown
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: DropdownButton<String>(
                  value: selectedEndService,
                  isExpanded: true,
                  dropdownColor: Colors.blue,
                  underline: SizedBox(),
                  icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                  style: TextStyle(color: Colors.white),
                  items: <String>[
                    "Cosmetic Bioengineering",
                    "Dermato-Genetics",
                    "Solar Dermatology",
                    "Dermato-Endocrinology",
                  ].map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      if (newValue != null) selectedEndService = newValue;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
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
