import 'package:flutter/material.dart';
import 'AllDoctor_Appointment.dart';
import '../HOME/Home.dart';
import 'Doctor_Appointment.dart';

class CalendarScreen extends StatefulWidget {
  final Doctor doctor;

  const CalendarScreen({super.key, required this.doctor});

  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime selectedDate = DateTime.now();
  int selectedMonth = DateTime.now().month;
  List<DateTime> selectedDates = [];

  final List<String> monthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  List<DateTime> getDaysInMonth(int year, int month) {
    var lastDay = DateTime(year, month + 1, 0);
    return List.generate(lastDay.day, (i) => DateTime(year, month, i + 1));
  }

  @override
  Widget build(BuildContext context) {
    var daysInMonth = getDaysInMonth(selectedDate.year, selectedMonth);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text('${widget.doctor.name.split(" ").first}\'s Calendar',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.blue),
            onPressed: () => Navigator.pop(context)),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AppointmentScreen(doctor: widget.doctor),
                ),
              );
            },
            icon: Icon(Icons.calendar_today, color: Colors.white, size: 18),
            label: Text("Schedule", style: TextStyle(color: Colors.white)),
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
          ),

          SizedBox(width: 8),
          IconButton(onPressed: () {}, icon: Icon(Icons.phone, color: Colors.blue)),
          IconButton(onPressed: () {}, icon: Icon(Icons.video_call, color: Colors.blue)),
          IconButton(onPressed: () {}, icon: Icon(Icons.message, color: Colors.blue)),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Doctor Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
                    ]),
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: AssetImage(widget.doctor.image),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.lightbulb, color: Colors.white, size: 18),
                                    SizedBox(width: 6),
                                    Text("15 Years",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 14)),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Text("Experience",
                                    style: TextStyle(color: Colors.white, fontSize: 12)),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.blue, borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        "Focus: Specialized in ${widget.doctor.specialty}.",
                        style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.black12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.doctor.name,
                              style: TextStyle(
                                  color: Colors.blue.shade900,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 6),
                          Text(widget.doctor.specialty,
                              style: TextStyle(color: Colors.black87, fontSize: 14)),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        SizedBox(width: 4),
                        Text(widget.doctor.rating.toString(),
                            style: TextStyle(color: Colors.black87, fontSize: 14)),
                        SizedBox(width: 20),
                        Icon(Icons.access_time, color: Colors.blue, size: 18),
                        SizedBox(width: 4),
                        Text("10am - 4pm",
                            style: TextStyle(color: Colors.black87, fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Profile heading
              Text("Profile",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900)),
              SizedBox(height: 8),
              Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.",
                style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
              ),
              SizedBox(height: 20),

              // Month Selector + Calendar
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
                    ]),
                child: Column(
                  children: [
                    // Month dropdown
                    Center(
                      child: SizedBox(
                        width: 150,
                        child: DropdownButton<int>(
                          isExpanded: true,
                          value: selectedMonth,
                          items: List.generate(
                              12,
                                  (index) => DropdownMenuItem(
                                  value: index + 1,
                                  child: Text(monthNames[index],
                                      style: TextStyle(fontWeight: FontWeight.bold)))),
                          onChanged: (month) {
                            if (month != null) {
                              setState(() {
                                selectedMonth = month;
                                selectedDates.clear();
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 12),

                    // Days row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"]
                          .map((d) => Text(d, style: TextStyle(fontWeight: FontWeight.bold)))
                          .toList(),
                    ),
                    SizedBox(height: 8),

                    // Dates Grid inside scrollable container
                    Container(
                      height: 300, // Adjust height as needed
                      child: GridView.builder(
                        physics: BouncingScrollPhysics(),
                        itemCount: daysInMonth.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7, mainAxisSpacing: 4, crossAxisSpacing: 4),
                        itemBuilder: (context, index) {
                          DateTime day = daysInMonth[index];
                          bool isSelected = selectedDates.contains(day);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (!selectedDates.contains(day)) selectedDates.add(day);
                              });
                            },
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.blue : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(day.day.toString(),
                                  style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.black87)),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
