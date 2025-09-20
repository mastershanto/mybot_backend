import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AuthService {
  static const int sessionDurationHours = 24;
  static const int refreshTokenDurationDays = 30;

  /// Hashes a password using SHA-256 with salt
  static String hashPassword(String password, String salt) {
    final bytes = utf8.encode(password + salt);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Generates a random salt
  static String generateSalt() {
    final random = Random.secure();
    final salt = List.generate(32, (index) => random.nextInt(256));
    return base64.encode(salt);
  }

  /// Generates a secure random token
  static String generateToken() {
    final random = Random.secure();
    final values = List.generate(32, (index) => random.nextInt(256));
    return base64.encode(values);
  }

  /// Verifies a password against its hash
  static bool verifyPassword(
      String password, String hashedPassword, String salt) {
    final computedHash = hashPassword(password, salt);
    return computedHash == hashedPassword;
  }

  /// Creates a new user session
  static Future<UserSession> createSession(Session session, int userId) async {
    final sessionToken = generateToken();
    final refreshToken = generateToken();
    final now = DateTime.now();

    final userSession = UserSession(
      userId: userId,
      sessionToken: sessionToken,
      refreshToken: refreshToken,
      createdAt: now,
      expiresAt: now.add(Duration(hours: sessionDurationHours)),
      lastAccessedAt: now,
      isActive: true,
    );

    return await UserSession.db.insertRow(session, userSession);
  }

  /// Validates a session token
  static Future<User?> validateSession(
      Session session, String sessionToken) async {
    final userSession = await UserSession.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionToken.equals(sessionToken) & t.isActive.equals(true),
    );

    if (userSession == null) return null;

    // Check if session is expired
    if (userSession.expiresAt.isBefore(DateTime.now())) {
      // Deactivate expired session
      await UserSession.db
          .updateRow(session, userSession.copyWith(isActive: false));
      return null;
    }

    // Update last accessed time
    await UserSession.db.updateRow(
      session,
      userSession.copyWith(lastAccessedAt: DateTime.now()),
    );

    // Get user
    final user = await User.db.findById(session, userSession.userId);
    return user?.isActive == true ? user : null;
  }

  /// Invalidates a session
  static Future<void> invalidateSession(
      Session session, String sessionToken) async {
    final userSession = await UserSession.db.findFirstRow(
      session,
      where: (t) => t.sessionToken.equals(sessionToken),
    );

    if (userSession != null) {
      await UserSession.db
          .updateRow(session, userSession.copyWith(isActive: false));
    }
  }

  /// Refreshes a session token
  static Future<UserSession?> refreshSession(
      Session session, String refreshToken) async {
    final userSession = await UserSession.db.findFirstRow(
      session,
      where: (t) =>
          t.refreshToken.equals(refreshToken) & t.isActive.equals(true),
    );

    if (userSession == null) return null;

    // Check if refresh token is still valid (within refresh token duration)
    if (userSession.createdAt
        .add(Duration(days: refreshTokenDurationDays))
        .isBefore(DateTime.now())) {
      // Deactivate expired session
      await UserSession.db
          .updateRow(session, userSession.copyWith(isActive: false));
      return null;
    }

    // Create new session tokens
    final newSessionToken = generateToken();
    final newRefreshToken = generateToken();
    final now = DateTime.now();

    final updatedSession = userSession.copyWith(
      sessionToken: newSessionToken,
      refreshToken: newRefreshToken,
      expiresAt: now.add(Duration(hours: sessionDurationHours)),
      lastAccessedAt: now,
    );

    return await UserSession.db.updateRow(session, updatedSession);
  }
}
