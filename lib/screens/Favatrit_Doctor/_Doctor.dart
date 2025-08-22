import 'package:flutter/material.dart';
import 'Favarite_Doctor.dart'; // your custom favorite screen
import 'Rating_doctor.dart';  // your custom rating screen
import '../HOME/Home.dart';
import 'doctor_info.dart';    // for Doctor model

class FavoriteDoctorScreen extends StatefulWidget {
  final List<Doctor> favoriteDoctors;
  FavoriteDoctorScreen({required this.favoriteDoctors});

  @override
  _FavoriteDoctorScreenState createState() => _FavoriteDoctorScreenState();
}

class _FavoriteDoctorScreenState extends State<FavoriteDoctorScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Filter + Sort doctors
    List<Doctor> filteredDoctors = widget.favoriteDoctors
        .where((doc) => doc.name.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
    filteredDoctors.sort((a, b) => a.name.compareTo(b.name));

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
          "Doctors",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.blue),
            onPressed: () async {
              // show search dialog
              final result = await showSearch<String>(
                context: context,
                delegate: DoctorSearchDelegate(widget.favoriteDoctors),
              );
              if (result != null) {
                setState(() {
                  searchQuery = result;
                });
              }
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sort + Filters Row
          // Sort + Filters Row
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
                          builder: (_) => RatingScreen(doctors: filteredDoctors),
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
                            doctors: filteredDoctors.where((doc) => doc.isFavorite).toList(),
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
                            maleDoctors: filteredDoctors.where((doc) => doc.gender == "Male").toList(),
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
                            femaleDoctors: filteredDoctors.where((doc) => doc.gender == "Female").toList(),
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
                ? Center(child: Text("No favorite doctors yet ❤"))
                : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                final doc = filteredDoctors[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Doctor Info
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: AssetImage(doc.image),
                            radius: 25,
                          ),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doc.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.blue,
                                ),
                              ),
                              Text(
                                doc.specialty,
                                style: TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 8),

                      // Action Row (Info button + icons together)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Info Button (left)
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

                          // Icons (right)
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.calendar_today,
                                    color: Colors.blue),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: Icon(Icons.help_outline,
                                    color: Colors.blue),
                                onPressed: () {},
                              ),
                              IconButton(
                                icon: Icon(Icons.info_outline,
                                    color: Colors.blue),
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

/// 🔍 Custom Search Delegate for Doctors
class DoctorSearchDelegate extends SearchDelegate<String> {
  final List<Doctor> doctors;
  DoctorSearchDelegate(this.doctors);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = "";
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, ""),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = doctors
        .where((doc) => doc.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
              backgroundImage: AssetImage(results[index].image)),
          title: Text(results[index].name),
          subtitle: Text(results[index].specialty),
          onTap: () => close(context, results[index].name),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context);
  }
}

/// 👨 Male Doctors Screen
class MaleDoctorsScreen extends StatelessWidget {
  final List<Doctor> maleDoctors;
  MaleDoctorsScreen({required this.maleDoctors});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Male Doctors")),
      body: maleDoctors.isEmpty
          ? Center(child: Text("No male doctors found"))
          : ListView.builder(
        itemCount: maleDoctors.length,
        itemBuilder: (context, index) {
          final doc = maleDoctors[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(doc.image),
            ),
            title: Text(doc.name),
            subtitle: Text(doc.specialty),
          );
        },
      ),
    );
  }
}

/// 👩 Female Doctors Screen
class FemaleDoctorsScreen extends StatelessWidget {
  final List<Doctor> femaleDoctors;
  FemaleDoctorsScreen({required this.femaleDoctors});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Female Doctors")),
      body: femaleDoctors.isEmpty
          ? Center(child: Text("No female doctors found"))
          : ListView.builder(
        itemCount: femaleDoctors.length,
        itemBuilder: (context, index) {
          final doc = femaleDoctors[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(doc.image),
            ),
            title: Text(doc.name),
            subtitle: Text(doc.specialty),
          );
        },
      ),
    );
  }
}
