import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/classrooms_screen.dart';
import 'screens/timetable_screen.dart';
import 'screens/availability_screen.dart';
import 'screens/booking_screen.dart';
import 'screens/report_issue_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Classroom Booking System',

      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),

      home: const LoginScreen(),

      routes: {
        '/login': (context) => const LoginScreen(),
        '/registration': (context) => const RegistrationScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/classrooms': (context) => const ClassroomsScreen(),
        '/timetable': (context) => const TimetableScreen(),
        '/availability': (context) => const AvailabilityScreen(),
        '/booking': (context) => const BookingScreen(),
        '/report-issue': (context) => const ReportIssueScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}