import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/api_key_service.dart';

class AuthMiddleware {
  /// Validates session token from headers and returns the user
  static Future<User?> validateSession(Session session, String? token) async {
    try {
      if (token == null) return null;

      // Remove 'Bearer ' prefix if present
      final sessionToken =
          token.startsWith('Bearer ') ? token.substring(7) : token;

      return await AuthService.validateSession(session, sessionToken);
    } catch (e) {
      return null;
    }
  }

  /// Validates API key and returns the user
  static Future<User?> validateApiKey(Session session, String? apiKey) async {
    try {
      if (apiKey == null) return null;

      return await ApiKeyService.validateApiKey(session, apiKey);
    } catch (e) {
      return null;
    }
  }

  /// Validates either session token or API key and returns the user
  static Future<User?> authenticate(Session session,
      {String? authToken, String? apiKey}) async {
    // Try session token first
    if (authToken != null) {
      var user = await validateSession(session, authToken);
      if (user != null) return user;
    }

    // Try API key
    if (apiKey != null) {
      var user = await validateApiKey(session, apiKey);
      return user;
    }

    return null;
  }

  /// Requires authentication and throws exception if not authenticated
  static Future<User> requireAuth(Session session,
      {String? authToken, String? apiKey}) async {
    final user =
        await authenticate(session, authToken: authToken, apiKey: apiKey);
    if (user == null) {
      throw Exception('Authentication required');
    }
    return user;
  }

  /// Checks if user has specific permission (for API key access)
  static Future<bool> hasPermission(
      Session session, String permission, String? apiKey) async {
    try {
      if (apiKey == null) {
        return true; // Session token access has all permissions
      }

      final hashedKey = ApiKeyService.hashApiKey(apiKey);
      final apiKeyRecord = await ApiKey.db.findFirstRow(
        session,
        where: (t) => t.keyHash.equals(hashedKey) & t.isActive.equals(true),
      );

      if (apiKeyRecord == null) return false;

      return ApiKeyService.hasPermission(apiKeyRecord, permission);
    } catch (e) {
      return false;
    }
  }
}
