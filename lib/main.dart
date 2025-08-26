//
// import 'package:flutter/material.dart';
// import 'package:wound_buddy_new/screens/auth/splash_screen.dart';
// //import 'package:google_fonts/google_fonts.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         // Set a French-style font globally
//        // textTheme: GoogleFonts.playfairDisplayTextTheme(
//         //  Theme.of(context).textTheme,
//         ),
//       //  primarySwatch: Colors.blue,
//     //  ),
//       home: SplashScreen(),
//     );
//   }
// }
//
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wound_buddy_new/screens/auth/splash_screen.dart';
import 'Language/localization_service.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocalizationService(), // Provide language state
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final locale = Provider.of<LocalizationService>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Telemedicine AI',
      theme: ThemeData(
        // Optional: set global font here
        // textTheme: GoogleFonts.playfairDisplayTextTheme(),
        primarySwatch: Colors.blue,
      ),
      home: SplashScreen(),
      // You can later wrap your app with locale if needed
    );
  }
}
