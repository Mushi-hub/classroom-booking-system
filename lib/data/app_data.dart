import '../models/user.dart';
import '../models/classroom.dart';
import '../models/timetable.dart';
import '../models/booking.dart';

class AppData {
  static User? currentUser;

  static List<User> users = [];

  static List<Booking> bookings = [];

  static List<Classroom> classrooms = [
    Classroom(id: '1', name: 'Room 101', location: 'Block A', capacity: 60),

    Classroom(id: '2', name: 'Room 102', location: 'Block A', capacity: 80),

    Classroom(id: '3', name: 'Room 103', location: 'Block B', capacity: 100),

    Classroom(id: '4', name: 'Room 104', location: 'Block B', capacity: 120),
  ];

  static List<Timetable> timetable = [
    Timetable(
      classroomId: '1',
      day: 'Monday',
      subject: 'Mobile Application Development',
      startTime: '08:00',
      endTime: '10:00',
    ),

    Timetable(
      classroomId: '2',
      day: 'Tuesday',
      subject: 'Computer Networks',
      startTime: '10:00',
      endTime: '12:00',
    ),

    Timetable(
      classroomId: '3',
      day: 'Wednesday',
      subject: 'Software Engineering',
      startTime: '13:00',
      endTime: '15:00',
    ),
  ];
}
