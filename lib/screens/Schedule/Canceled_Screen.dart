import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../HOME/Home.dart';
import '../Notification_chat/Chat.dart';
import '../Profile/Profile.dart';
import 'Doctor_profile.dart'; // Doctor model
import '../../Language/localization_service.dart';

class CancelAppointmentScreen extends StatefulWidget {
  final Doctor doctor;

  const CancelAppointmentScreen({Key? key, required this.doctor})
      : super(key: key);

  @override
  State<CancelAppointmentScreen> createState() =>
      _CancelAppointmentScreenState();
}

class _CancelAppointmentScreenState extends State<CancelAppointmentScreen> {
  String? _selectedReason;
  final TextEditingController _reasonController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);

    final List<String> reasons = [
      locale.text('reason_reschedule'),
      locale.text('reason_weather'),
      locale.text('reason_work'),
      locale.text('reason_other'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(locale.text('cancel_appointment'),
            style: const TextStyle(color: Colors.blue)),
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.blue),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Text(
              locale.text('cancel_info_text'),
              style: const TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 20),

            Text(
              locale.text('reason_for_cancellation'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ...reasons.map((reason) {
              return RadioListTile<String>(
                title: Text(reason),
                value: reason,
                groupValue: _selectedReason,
                activeColor: Colors.blue,
                onChanged: (val) {
                  setState(() {
                    _selectedReason = val;
                  });
                },
              );
            }),

            const SizedBox(height: 10),
            TextField(
              controller: _reasonController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: locale.text('enter_reason_hint'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedReason != null ||
                      _reasonController.text.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(locale.text('cancel_success')),
                      ),
                    );
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(locale.text('cancel_select_reason')),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  locale.text('cancel_appointment'),
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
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
                  doctorName: widget.doctor.name,
                  doctorImage: widget.doctor.image,
                ),
              ),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  doctorName: widget.doctor.name,
                  doctorImage: widget.doctor.image,
                ),
              ),
            );
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => CalendarScreen(
                  doctor: widget.doctor,
                ),
              ),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home), label: locale.text('home')),
          BottomNavigationBarItem(
              icon: const Icon(Icons.chat_bubble_outline),
              label: locale.text('chat')),
          BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              label: locale.text('profile')),
          BottomNavigationBarItem(
              icon: const Icon(Icons.calendar_today_outlined),
              label: locale.text('calendar')),
        ],
      ),
    );
  }
}
