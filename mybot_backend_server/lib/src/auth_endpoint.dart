import 'package:serverpod/serverpod.dart';
import 'generated/protocol.dart';
import 'services/auth_service.dart';

class AuthEndpoint extends Endpoint {
  /// Register a new user
  Future<AuthResponse> register(
      Session session, RegisterRequest request) async {
    try {
      // Validate input
      if (request.email.isEmpty ||
          request.password.isEmpty ||
          request.username.isEmpty) {
        return AuthResponse(
          success: false,
          message: 'All fields are required',
        );
      }

      // Check if user already exists
      final existingUser = await User.db.findFirstRow(
        session,
        where: (t) =>
            t.email.equals(request.email) | t.username.equals(request.username),
      );

      if (existingUser != null) {
        return AuthResponse(
          success: false,
          message: 'User with this email or username already exists',
        );
      }

      // Create new user
      final salt = AuthService.generateSalt();
      final passwordHash = AuthService.hashPassword(request.password, salt);

      final user = User(
        username: request.username,
        email: request.email,
        passwordHash: '${passwordHash}:${salt}', // Store hash and salt together
        createdAt: DateTime.now(),
        isActive: true,
      );

      final createdUser = await User.db.insertRow(session, user);

      // Create session
      final userSession =
          await AuthService.createSession(session, createdUser.id!);

      return AuthResponse(
        success: true,
        message: 'User registered successfully',
        user: createdUser,
        sessionToken: userSession.sessionToken,
        refreshToken: userSession.refreshToken,
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Registration failed: ${e.toString()}',
      );
    }
  }

  /// Login user
  Future<AuthResponse> login(Session session, LoginRequest request) async {
    try {
      // Find user by email
      final user = await User.db.findFirstRow(
        session,
        where: (t) => t.email.equals(request.email) & t.isActive.equals(true),
      );

      if (user == null) {
        return AuthResponse(
          success: false,
          message: 'Invalid email or password',
        );
      }

      // Extract hash and salt
      final parts = user.passwordHash.split(':');
      if (parts.length != 2) {
        return AuthResponse(
          success: false,
          message: 'Invalid password format',
        );
      }

      final storedHash = parts[0];
      final salt = parts[1];

      // Verify password
      final computedHash = AuthService.hashPassword(request.password, salt);
      if (computedHash != storedHash) {
        return AuthResponse(
          success: false,
          message: 'Invalid email or password',
        );
      }

      // Create session
      final userSession = await AuthService.createSession(session, user.id!);

      return AuthResponse(
        success: true,
        message: 'Login successful',
        user: user,
        sessionToken: userSession.sessionToken,
        refreshToken: userSession.refreshToken,
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Login failed: ${e.toString()}',
      );
    }
  }

  /// Logout user
  Future<AuthResponse> logout(Session session, String sessionToken) async {
    try {
      await AuthService.invalidateSession(session, sessionToken);
      return AuthResponse(
        success: true,
        message: 'Logout successful',
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Logout failed: ${e.toString()}',
      );
    }
  }

  /// Refresh session token
  Future<AuthResponse> refreshToken(
      Session session, String refreshToken) async {
    try {
      final userSession =
          await AuthService.refreshSession(session, refreshToken);

      if (userSession == null) {
        return AuthResponse(
          success: false,
          message: 'Invalid or expired refresh token',
        );
      }

      final user = await User.db.findById(session, userSession.userId);

      return AuthResponse(
        success: true,
        message: 'Token refreshed successfully',
        user: user,
        sessionToken: userSession.sessionToken,
        refreshToken: userSession.refreshToken,
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Token refresh failed: ${e.toString()}',
      );
    }
  }

  /// Validate session token
  Future<User?> validateSession(Session session, String sessionToken) async {
    try {
      return await AuthService.validateSession(session, sessionToken);
    } catch (e) {
      return null;
    }
  }
}
