import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';
import '../HOME/Home.dart';
import 'AllDoctor_Appointment.dart';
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

  final List<String> monthKeys = [
    'january', 'february', 'march', 'april', 'may', 'june',
    'july', 'august', 'september', 'october', 'november', 'december'
  ];

  List<DateTime> getDaysInMonth(int year, int month) {
    var lastDay = DateTime(year, month + 1, 0);
    return List.generate(lastDay.day, (i) => DateTime(year, month, i + 1));
  }

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);
    var daysInMonth = getDaysInMonth(selectedDate.year, selectedMonth);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          "${widget.doctor.name.split(" ").first} ${locale.text('calendar')}",
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.blue),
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
            icon: const Icon(Icons.calendar_today, color: Colors.white, size: 18),
            label: Text(locale.text('schedule'),
                style: const TextStyle(color: Colors.white)),
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(onPressed: () {}, icon: const Icon(Icons.phone, color: Colors.blue)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.video_call, color: Colors.blue)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.message, color: Colors.blue)),
          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Doctor Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
                    ]),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 45,
                          backgroundImage: AssetImage(widget.doctor.image),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.lightbulb,
                                        color: Colors.white, size: 18),
                                    const SizedBox(width: 6),
                                    Text("15 ${locale.text('years')}",
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 14)),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(locale.text('experience'),
                                    style: const TextStyle(color: Colors.white, fontSize: 12)),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.blue, borderRadius: BorderRadius.circular(12)),
                      child: Text(
                        "${locale.text('focus')}: ${widget.doctor.specialty}",
                        style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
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
                          const SizedBox(height: 6),
                          Text(widget.doctor.specialty,
                              style: const TextStyle(color: Colors.black87, fontSize: 14)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        const SizedBox(width: 4),
                        Text(widget.doctor.rating.toString(),
                            style: const TextStyle(color: Colors.black87, fontSize: 14)),
                        const SizedBox(width: 20),
                        const Icon(Icons.access_time, color: Colors.blue, size: 18),
                        const SizedBox(width: 4),
                        Text("10am - 4pm",
                            style: const TextStyle(color: Colors.black87, fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Profile heading
              Text(locale.text('profile'),
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900)),
              const SizedBox(height: 8),
              Text(
                locale.text('profile_desc'),
                style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.4),
              ),
              const SizedBox(height: 20),

              // Month Selector + Calendar
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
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
                                  child: Text(locale.text(monthKeys[index]),
                                      style: const TextStyle(fontWeight: FontWeight.bold)))),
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
                    const SizedBox(height: 12),

                    // Days row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        locale.text('mon'),
                        locale.text('tue'),
                        locale.text('wed'),
                        locale.text('thu'),
                        locale.text('fri'),
                        locale.text('sat'),
                        locale.text('sun'),
                      ]
                          .map((d) => Text(d, style: const TextStyle(fontWeight: FontWeight.bold)))
                          .toList(),
                    ),
                    const SizedBox(height: 8),

                    // Dates Grid inside scrollable container
                    SizedBox(
                      height: 300,
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: daysInMonth.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
          BottomNavigationBarItem(icon: const Icon(Icons.home), label: locale.text('home')),
          BottomNavigationBarItem(icon: const Icon(Icons.chat_bubble_outline), label: locale.text('chat')),
          BottomNavigationBarItem(icon: const Icon(Icons.person_outline), label: locale.text('profile')),
          BottomNavigationBarItem(icon: const Icon(Icons.calendar_today_outlined), label: locale.text('calendar')),
        ],
      ),
    );
  }
}
