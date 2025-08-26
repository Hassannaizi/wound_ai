import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';
import '../HOME/Home.dart';
import '../Profile/Profile.dart';
import '../Schedule/Doctor_profile.dart';

class ChatScreen extends StatefulWidget {
  final String doctorName;
  final String doctorImage;

  const ChatScreen({
    super.key,
    required this.doctorName,
    required this.doctorImage,
  });

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  late List<Map<String, dynamic>> _messages;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize messages using the provided localization service
    final localization = Provider.of<LocalizationService>(context, listen: false);
    _updateMessages(localization);
  }

  void _updateMessages(LocalizationService localization) {
    _messages = [
      {
        "text": localization.text('chat_msg_1'),
        "time": "09:00",
        "isMe": false
      },
      {
        "text": localization.text('chat_msg_1'),
        "time": "09:30",
        "isMe": true
      },
      {
        "text": localization.text('chat_msg_1'),
        "time": "09:43",
        "isMe": false
      },
      {
        "text": localization.text('voice_message'), // 🎤 Voice message
        "time": "09:50",
        "isMe": true
      },
      {
        "text": localization.text('chat_msg_3'),
        "time": "09:55",
        "isMe": false
      },
    ];
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _messages.add({
        "text": _controller.text.trim(),
        "time": TimeOfDay.now().format(context),
        "isMe": true,
      });
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final String firstName = widget.doctorName.split(" ").first;
    final localization = Provider.of<LocalizationService>(context); // Use Provider

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage(widget.doctorImage)),
            const SizedBox(width: 8),
            Text(firstName,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600)),
          ],
        ),
        actions: const [
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.videocam, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg["isMe"]
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: msg["isMe"] ? Colors.blue[600] : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 3,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: msg["isMe"]
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Text(
                          msg["text"],
                          style: TextStyle(
                            color: msg["isMe"] ? Colors.white : Colors.black87,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          msg["time"],
                          style: TextStyle(
                            color: msg["isMe"]
                                ? Colors.white70
                                : Colors.grey[600],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "$firstName ${localization.text('typing')}", // Added doctor name
                style: const TextStyle(
                    color: Colors.black54, fontStyle: FontStyle.italic),
              ),
            ),
          ),
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              color: Colors.white,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: Colors.blue),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: localization.text('write_here'),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => DoctorDashboard()));
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  doctorName: widget.doctorName,
                  doctorImage: widget.doctorImage,
                ),
              ),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home), label: localization.text('home')),
          BottomNavigationBarItem(
              icon: const Icon(Icons.chat_bubble_outline),
              label: localization.text('chat')),
          BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              label: localization.text('profile')),
          BottomNavigationBarItem(
              icon: const Icon(Icons.calendar_today_outlined),
              label: localization.text('calendar')),
        ],
      ),
    );
  }
}