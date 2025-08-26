// import 'package:flutter/material.dart';
// import '../HOME/Home.dart';
// import '../Schedule/Doctor_profile.dart';
//
// class DoctorInfoScreen extends StatefulWidget {
//   final Doctor doctor;
//
//   const DoctorInfoScreen({required this.doctor, Key? key}) : super(key: key);
//
//   @override
//   _DoctorInfoScreenState createState() => _DoctorInfoScreenState();
// }
//
// class _DoctorInfoScreenState extends State<DoctorInfoScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//
//       // ✅ AppBar
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 1,
//         title: Text(
//           "Doctor Info",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         actions: [
//           IconButton(
//             onPressed: () {},
//             icon: Icon(Icons.search, color: Colors.blue),
//           ),
//         ],
//       ),
//
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               // 📌 Sort Row
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: [
//                       Text(
//                         "Sort by",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                       SizedBox(width: 10),
//                       ElevatedButton.icon(
//                         onPressed: () {},
//                         icon: Icon(Icons.sort_by_alpha, color: Colors.white),
//                         label: Text("A → Z"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.blue,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 15),
//                       Icon(Icons.star, color: Colors.blue),
//                       SizedBox(width: 10),
//                       Icon(Icons.favorite, color: Colors.blue),
//                       SizedBox(width: 10),
//                       Icon(Icons.male, color: Colors.blue),
//                       SizedBox(width: 10),
//                       Icon(Icons.female, color: Colors.blue),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 10),
//
//               // ✅ Doctor Card
//               Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.black12,
//                         blurRadius: 6,
//                         offset: Offset(0, 3))
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       // Row 1: Doctor image + Experience
//                       Row(
//                         children: [
//                           CircleAvatar(
//                             radius: 45,
//                             backgroundImage: AssetImage(widget.doctor.image),
//                           ),
//                           SizedBox(width: 16),
//                           Expanded(
//                             child: Container(
//                               padding: EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 color: Colors.blue,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Column(
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.lightbulb,
//                                           color: Colors.white, size: 18),
//                                       SizedBox(width: 6),
//                                       Text("15 Years",
//                                           style: TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 14)),
//                                     ],
//                                   ),
//                                   SizedBox(height: 4),
//                                   Text("Experience",
//                                       style: TextStyle(
//                                           color: Colors.white, fontSize: 12)),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       SizedBox(height: 16),
//
//                       // Focus container
//                       Container(
//                         width: double.infinity,
//                         padding: EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.blue,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Text(
//                           "Focus: The impact of hormonal imbalances on skin conditions, "
//                               "specializing in acne, hirsutism, and other skin disorders.",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 13,
//                             height: 1.4,
//                           ),
//                         ),
//                       ),
//
//                       SizedBox(height: 16),
//
//                       // Doctor Name & Specialty
//                       Container(
//                         width: double.infinity,
//                         padding: EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: Colors.black12),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(widget.doctor.name,
//                                 style: TextStyle(
//                                     color: Colors.blue.shade900,
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.bold)),
//                             SizedBox(height: 6),
//                             Text(widget.doctor.specialty,
//                                 style: TextStyle(
//                                     color: Colors.black87, fontSize: 14)),
//                           ],
//                         ),
//                       ),
//
//                       SizedBox(height: 16),
//
//                       // Ratings + Time
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         alignment: WrapAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(Icons.star, color: Colors.amber, size: 20),
//                               SizedBox(width: 4),
//                               Text("4.8",
//                                   style: TextStyle(
//                                       color: Colors.black87, fontSize: 14)),
//                             ],
//                           ),
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(Icons.access_time,
//                                   color: Colors.blue, size: 20),
//                               SizedBox(width: 6),
//                               Text("Mon–Fri",
//                                   style: TextStyle(color: Colors.black54)),
//                             ],
//                           ),
//                           Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(Icons.calendar_today,
//                                   color: Colors.blue, size: 20),
//                               SizedBox(width: 6),
//                               Text("10am–4pm",
//                                   style: TextStyle(color: Colors.black54)),
//                             ],
//                           ),
//                         ],
//                       ),
//
//                       SizedBox(height: 20),
//
//                       // Bottom Row: Schedule button + icons
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//
// // In your Row with Schedule button:
//                       ElevatedButton.icon(
//                           onPressed: () {
//                 // Navigate to CalendarScreen and pass the doctor object
//                 Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => CalendarScreen(doctor: widget.doctor),
//                 ),
//               );
//       },
//         icon: Icon(Icons.calendar_today, color: Colors.white),
//         label: Text("Schedule"),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.blue,
//           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//           shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//
//       Row(
//                             children: [
//                               _iconCircle(Icons.info_outline),
//                               SizedBox(width: 8),
//                               _iconCircle(Icons.help_outline),
//                               SizedBox(width: 8),
//                               _iconCircle(Icons.star, color: Colors.amber),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               // ✅ Additional Sections
//               _section("Profile",
//                   "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."),
//               _section("Career Path",
//                   "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."),
//               _section("Highlights",
//                   "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."),
//             ],
//           ),
//         ),
//       ),
//
//       // ✅ Bottom NavBar
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.blue,
//         selectedItemColor: Colors.white,
//         unselectedItemColor: Colors.white70,
//         showSelectedLabels: false,
//         showUnselectedLabels: false,
//         items: [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.chat_bubble_outline), label: ''),
//           BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.calendar_today_outlined), label: ''),
//         ],
//       ),
//     );
//   }
//
//   // 🔹 Reusable Section Widget
//   Widget _section(String title, String content) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blue.shade900)),
//           SizedBox(height: 8),
//           Text(content,
//               style: TextStyle(
//                   fontSize: 14, color: Colors.black87, height: 1.4)),
//         ],
//       ),
//     );
//   }
//
//   Widget _iconCircle(IconData icon, {Color color = Colors.blue}) {
//     return CircleAvatar(
//       radius: 20,
//       backgroundColor: Colors.blue.shade50,
//       child: Icon(icon, color: color),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Language/localization_service.dart';
import '../HOME/Home.dart';
import '../Schedule/Doctor_profile.dart';


class DoctorInfoScreen extends StatefulWidget {
  final Doctor doctor;

  const DoctorInfoScreen({required this.doctor, Key? key}) : super(key: key);

  @override
  _DoctorInfoScreenState createState() => _DoctorInfoScreenState();
}

class _DoctorInfoScreenState extends State<DoctorInfoScreen> {
  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LocalizationService>(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // ✅ AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          lang.text('doctor_info'),
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.blue),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 📌 Sort Row
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Text(lang.text('sort_by'),
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                      SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.sort_by_alpha, color: Colors.white),
                        label: Text(lang.text('a_to_z')),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Icon(Icons.star, color: Colors.blue),
                      SizedBox(width: 10),
                      Icon(Icons.favorite, color: Colors.blue),
                      SizedBox(width: 10),
                      Icon(Icons.male, color: Colors.blue),
                      SizedBox(width: 10),
                      Icon(Icons.female, color: Colors.blue),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              // ✅ Doctor Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Row 1: Doctor image + Experience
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
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.lightbulb, color: Colors.white, size: 18),
                                      SizedBox(width: 6),
                                      Text("15 Years",
                                          style: TextStyle(color: Colors.white, fontSize: 14)),
                                    ],
                                  ),
                                  SizedBox(height: 4),
                                  Text(lang.text('experience'),
                                      style: TextStyle(color: Colors.white, fontSize: 12)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16),

                      // Focus container
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          lang.text('focus'),
                          style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
                        ),
                      ),

                      SizedBox(height: 16),

                      // Doctor Name & Specialty
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.black12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.doctor.name,
                                style: TextStyle(color: Colors.blue.shade900, fontSize: 20, fontWeight: FontWeight.bold)),
                            SizedBox(height: 6),
                            Text(widget.doctor.specialty,
                                style: TextStyle(color: Colors.black87, fontSize: 14)),
                          ],
                        ),
                      ),

                      SizedBox(height: 16),

                      // Ratings + Time
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.spaceBetween,
                        children: [
                          Row(mainAxisSize: MainAxisSize.min, children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            SizedBox(width: 4),
                            Text(lang.text('rating'), style: TextStyle(color: Colors.black87, fontSize: 14)),
                          ]),
                          Row(mainAxisSize: MainAxisSize.min, children: [
                            Icon(Icons.access_time, color: Colors.blue, size: 20),
                            SizedBox(width: 6),
                            Text(lang.text('working_days'), style: TextStyle(color: Colors.black54)),
                          ]),
                          Row(mainAxisSize: MainAxisSize.min, children: [
                            Icon(Icons.calendar_today, color: Colors.blue, size: 20),
                            SizedBox(width: 6),
                            Text(lang.text('working_hours'), style: TextStyle(color: Colors.black54)),
                          ]),
                        ],
                      ),

                      SizedBox(height: 20),

                      // Bottom Row: Schedule button + icons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CalendarScreen(doctor: widget.doctor),
                                ),
                              );
                            },
                            icon: Icon(Icons.calendar_today, color: Colors.white),
                            label: Text(lang.text('schedule')),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                          Row(
                            children: [
                              _iconCircle(Icons.info_outline),
                              SizedBox(width: 8),
                              _iconCircle(Icons.help_outline),
                              SizedBox(width: 8),
                              _iconCircle(Icons.star, color: Colors.amber),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // ✅ Additional Sections
              _section(lang.text('profile'), "Lorem ipsum dolor sit amet, consectetur adipiscing elit."),
              _section(lang.text('career_path'), "Lorem ipsum dolor sit amet, consectetur adipiscing elit."),
              _section(lang.text('highlights'), "Lorem ipsum dolor sit amet, consectetur adipiscing elit."),
            ],
          ),
        ),
      ),

      // ✅ Bottom NavBar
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

  Widget _section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade900)),
        SizedBox(height: 8),
        Text(content, style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.4)),
      ]),
    );
  }

  Widget _iconCircle(IconData icon, {Color color = Colors.blue}) {
    return CircleAvatar(radius: 20, backgroundColor: Colors.blue.shade50, child: Icon(icon, color: color));
  }
}
