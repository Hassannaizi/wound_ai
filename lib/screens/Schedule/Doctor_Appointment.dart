import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'AllDoctor_Appointment.dart';
import '../HOME/Home.dart';
import 'AppointmentDetailsScreen.dart';
import '../../Language/localization_service.dart';

class AppointmentScreen extends StatefulWidget {
  final Doctor doctor;

  const AppointmentScreen({Key? key, required this.doctor}) : super(key: key);

  @override
  _AppointmentScreenState createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  int selectedMonth = DateTime.now().month;
  int selectedDayIndex = 0;
  DateTime? selectedDate;

  List<String> monthKeys = [
    "january", "february", "march", "april", "may", "june",
    "july", "august", "september", "october", "november", "december"
  ];

  List<String> weekDayKeys = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"];

  List<String> timeSlots = [
    "09:00 AM", "09:30 AM", "10:00 AM", "10:30 AM", "11:00 AM",
    "11:30 AM", "12:00 PM", "12:30 PM", "01:00 PM", "01:30 PM",
    "02:00 PM", "02:30 PM", "03:00 PM", "03:30 PM", "04:00 PM"
  ];
  String? selectedTime;

  String selectedPatient = "yourself"; // key
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  String gender = "male"; // key
  TextEditingController problemController = TextEditingController();

  Map<String, dynamic> appointmentData = {};

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          widget.doctor.name,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.phone, color: Colors.white)),
          IconButton(onPressed: () {}, icon: Icon(Icons.message, color: Colors.white)),
          IconButton(onPressed: () {}, icon: Icon(Icons.video_call, color: Colors.white)),
          IconButton(onPressed: () {}, icon: Icon(Icons.favorite, color: Colors.white)),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Month/Day Selection
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
                      ),
                      child: Column(
                        children: [
                          // Month selector
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back),
                                onPressed: () {
                                  setState(() {
                                    if (selectedMonth > 1) selectedMonth--;
                                  });
                                },
                              ),
                              DropdownButton<int>(
                                value: selectedMonth,
                                items: List.generate(
                                  12,
                                      (index) => DropdownMenuItem(
                                    value: index + 1,
                                    child: Text(locale.text(monthKeys[index])),
                                  ),
                                ),
                                onChanged: (month) {
                                  if (month != null) {
                                    setState(() {
                                      selectedMonth = month;
                                    });
                                  }
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.arrow_forward),
                                onPressed: () {
                                  setState(() {
                                    if (selectedMonth < 12) selectedMonth++;
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          // Day selector
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back),
                                onPressed: () {
                                  setState(() {
                                    if (selectedDayIndex > 0) selectedDayIndex--;
                                  });
                                },
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(31, (index) {
                                      int dayNumber = index + 1;
                                      bool isSelected = selectedDayIndex == index;
                                      DateTime dayDate = DateTime(DateTime.now().year, selectedMonth, dayNumber);
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            selectedDayIndex = index;
                                            selectedDate = dayDate;
                                          });
                                        },
                                        child: Container(
                                          width: 60,
                                          margin: EdgeInsets.symmetric(horizontal: 4),
                                          padding: EdgeInsets.symmetric(vertical: 8),
                                          decoration: BoxDecoration(
                                            color: isSelected ? Colors.blue : Colors.grey.shade200,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                locale.text(weekDayKeys[(dayDate.weekday - 1) % 7]),
                                                style: TextStyle(
                                                  color: isSelected ? Colors.white : Colors.black87,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                "$dayNumber",
                                                style: TextStyle(
                                                  color: isSelected ? Colors.white : Colors.black87,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.arrow_forward),
                                onPressed: () {
                                  setState(() {
                                    if (selectedDayIndex < 30) selectedDayIndex++;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),

                    // --- Available Time
                    Text(locale.text("available_time"), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: timeSlots.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 6,
                        crossAxisSpacing: 6,
                        childAspectRatio: 2.5,
                      ),
                      itemBuilder: (context, index) {
                        String time = timeSlots[index];
                        bool isSelected = selectedTime == time;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedTime = time;
                            });
                          },
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.blue : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              time,
                              style: TextStyle(color: isSelected ? Colors.white : Colors.black87),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 12),
                    Divider(color: Colors.blue, thickness: 2),
                    SizedBox(height: 12),

                    // --- Patient Details
                    Text(locale.text("patient_details"), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedPatient = "yourself";
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedPatient == "yourself" ? Colors.blue : Colors.grey.shade300,
                          ),
                          child: Text(
                            locale.text("yourself"),
                            style: TextStyle(
                              color: selectedPatient == "yourself" ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedPatient = "other_person";
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedPatient == "other_person" ? Colors.blue : Colors.grey.shade300,
                          ),
                          child: Text(
                            locale.text("other_person"),
                            style: TextStyle(
                              color: selectedPatient == "other_person" ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(labelText: locale.text("name"), border: OutlineInputBorder()),
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: ageController,
                      decoration: InputDecoration(labelText: locale.text("age"), border: OutlineInputBorder()),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Radio<String>(
                          value: "male",
                          groupValue: gender,
                          onChanged: (value) {
                            setState(() {
                              gender = value!;
                            });
                          },
                        ),
                        Text(locale.text("male")),
                        Radio<String>(
                          value: "female",
                          groupValue: gender,
                          onChanged: (value) {
                            setState(() {
                              gender = value!;
                            });
                          },
                        ),
                        Text(locale.text("female")),
                        Radio<String>(
                          value: "other",
                          groupValue: gender,
                          onChanged: (value) {
                            setState(() {
                              gender = value!;
                            });
                          },
                        ),
                        Text(locale.text("other")),
                      ],
                    ),
                    SizedBox(height: 12),
                    Divider(color: Colors.blue, thickness: 2),
                    SizedBox(height: 12),
                    Text(locale.text("describe_problem"), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    TextField(
                      controller: problemController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: locale.text("problem_hint"),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 20),

                    // --- Save button
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          appointmentData = {
                            "month": selectedMonth,
                            "dayIndex": selectedDayIndex,
                            "date": selectedDate,
                            "time": selectedTime,
                            "patientType": selectedPatient,
                            "name": nameController.text,
                            "age": ageController.text,
                            "gender": gender,
                            "problem": problemController.text,
                          };

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AppointmentDetailsScreen(
                                doctor: widget.doctor,
                                appointmentData: appointmentData,
                              ),
                            ),
                          );
                        },
                        child: Text(locale.text("save_appointment")),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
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
