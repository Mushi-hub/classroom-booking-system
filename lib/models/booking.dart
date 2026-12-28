class Booking {
  final String classroomId;
  final String registrationNumber;
  final DateTime date;
  final String startTime;
  final String endTime;
  final String purpose;

  Booking({
    required this.classroomId,
    required this.registrationNumber,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.purpose,
  });
}
