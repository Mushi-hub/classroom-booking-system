import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:cryptography/cryptography.dart';

import '../models/user.dart';
import 'app_data.dart';

class AuthService {
  static const adminEmail = 'admin@example.test';

  static String generateSalt() {
    final random = Random.secure();

    final bytes = List<int>.generate(16, (_) => random.nextInt(256));

    return base64Encode(bytes);
  }

  static Future<String> hashPassword(String password, String salt) async {
    final algorithm = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 600000,
      bits: 256,
    );

    final key = await algorithm.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: base64Decode(salt),
    );

    final bytes = await key.extractBytes();

    return base64Encode(bytes);
  }

  static Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String course,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();

    if (cleanEmail == adminEmail ||
        AppData.users.any((user) => user.email == cleanEmail)) {
      return false;
    }

    final salt = generateSalt();

    final hash = await hashPassword(password, salt);

    if (AppData.users.any((user) => user.email == cleanEmail)) {
      return false;
    }

    final user = User(
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      email: cleanEmail,
      course: course.trim(),
      passwordHash: hash,
      salt: salt,
    );

    AppData.users.add(user);

    return true;
  }

  static Future<bool> login(String email, String password) async {
    final cleanEmail = email.trim().toLowerCase();

    if (kDebugMode &&
        cleanEmail == adminEmail &&
        password == 'Admin@Group8#2026') {
      AppData.currentUser = User(
        firstName: 'System',
        lastName: 'Administrator',
        email: adminEmail,
        course: 'Administration',
        passwordHash: '',
        salt: '',
        role: 'Admin',
      );

      return true;
    }

    for (final user in AppData.users) {
      if (user.email == cleanEmail) {
        final hash = await hashPassword(password, user.salt);

        if (hash == user.passwordHash) {
          AppData.currentUser = user;
          return true;
        }
      }
    }

    return false;
  }

  static void logout() {
    AppData.currentUser = null;
  }
}
