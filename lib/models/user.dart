class User {
  final String firstName;
  final String lastName;
  final String email;
  final String course;
  final String passwordHash;
  final String salt;
  final String role;
  final String registrationNumber;

  User({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.course,
    required this.passwordHash,
    required this.salt,
    this.registrationNumber = '',
    this.role = 'CR',
  });

  String get name => '$firstName $lastName';

  bool get isAdmin => role == 'Admin';
}
