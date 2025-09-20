import 'package:serverpod/serverpod.dart';
import 'generated/protocol.dart';
import 'services/api_key_service.dart';
import 'middleware/auth_middleware.dart';

class ApiKeyEndpoint extends Endpoint {
  /// Create a new API key for authenticated user
  Future<ApiKey?> createApiKey(
    Session session,
    String sessionToken,
    String name,
    String permissions, {
    DateTime? expiresAt,
  }) async {
    try {
      // Validate user session
      final user = await AuthMiddleware.validateSession(session, sessionToken);
      if (user == null) {
        throw Exception('Invalid session');
      }

      return await ApiKeyService.createApiKey(
        session,
        user.id!,
        name,
        permissions,
        expiresAt: expiresAt,
      );
    } catch (e) {
      print('Error creating API key: $e');
      return null;
    }
  }

  /// Get all API keys for authenticated user
  Future<List<ApiKey>> getUserApiKeys(
      Session session, String sessionToken) async {
    try {
      // Validate user session
      final user = await AuthMiddleware.validateSession(session, sessionToken);
      if (user == null) {
        return [];
      }

      return await ApiKeyService.getUserApiKeys(session, user.id!);
    } catch (e) {
      print('Error getting user API keys: $e');
      return [];
    }
  }

  /// Revoke an API key
  Future<bool> revokeApiKey(
    Session session,
    String sessionToken,
    int apiKeyId,
  ) async {
    try {
      // Validate user session
      final user = await AuthMiddleware.validateSession(session, sessionToken);
      if (user == null) {
        return false;
      }

      return await ApiKeyService.revokeApiKey(session, apiKeyId, user.id!);
    } catch (e) {
      print('Error revoking API key: $e');
      return false;
    }
  }

  /// Validate an API key (for testing purposes)
  Future<User?> validateApiKey(Session session, String apiKey) async {
    try {
      return await ApiKeyService.validateApiKey(session, apiKey);
    } catch (e) {
      print('Error validating API key: $e');
      return null;
    }
  }
}
