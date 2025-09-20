import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class ApiKeyService {
  /// Generates a new API key
  static String generateApiKey() {
    final random = Random.secure();
    final values = List.generate(32, (index) => random.nextInt(256));
    return 'sk-${base64.encode(values).replaceAll('/', '').replaceAll('+', '').substring(0, 48)}';
  }

  /// Hashes an API key for storage
  static String hashApiKey(String apiKey) {
    final bytes = utf8.encode(apiKey);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Creates a new API key for a user
  static Future<ApiKey?> createApiKey(
    Session session,
    int userId,
    String name,
    String permissions, {
    DateTime? expiresAt,
  }) async {
    try {
      final rawKey = generateApiKey();
      final keyHash = hashApiKey(rawKey);

      final apiKey = ApiKey(
        name: name,
        keyHash: keyHash,
        userId: userId,
        permissions: permissions,
        createdAt: DateTime.now(),
        expiresAt: expiresAt,
        isActive: true,
      );

      final createdKey = await ApiKey.db.insertRow(session, apiKey);

      // Return the key with the raw value for one-time display
      return createdKey.copyWith(keyHash: rawKey);
    } catch (e) {
      print('Error creating API key: $e');
      return null;
    }
  }

  /// Validates an API key and returns the associated user
  static Future<User?> validateApiKey(Session session, String apiKey) async {
    try {
      final keyHash = hashApiKey(apiKey);

      final apiKeyRecord = await ApiKey.db.findFirstRow(
        session,
        where: (t) => t.keyHash.equals(keyHash) & t.isActive.equals(true),
      );

      if (apiKeyRecord == null) return null;

      // Check if key is expired
      if (apiKeyRecord.expiresAt != null &&
          apiKeyRecord.expiresAt!.isBefore(DateTime.now())) {
        // Deactivate expired key
        await ApiKey.db.updateRow(
          session,
          apiKeyRecord.copyWith(isActive: false),
        );
        return null;
      }

      // Update last used time
      await ApiKey.db.updateRow(
        session,
        apiKeyRecord.copyWith(lastUsedAt: DateTime.now()),
      );

      // Get and return the user
      final user = await User.db.findById(session, apiKeyRecord.userId);
      return user?.isActive == true ? user : null;
    } catch (e) {
      print('Error validating API key: $e');
      return null;
    }
  }

  /// Gets all API keys for a user
  static Future<List<ApiKey>> getUserApiKeys(
      Session session, int userId) async {
    try {
      return await ApiKey.db.find(
        session,
        where: (t) => t.userId.equals(userId) & t.isActive.equals(true),
        orderBy: (t) => t.createdAt,
        orderDescending: true,
      );
    } catch (e) {
      print('Error getting user API keys: $e');
      return [];
    }
  }

  /// Revokes an API key
  static Future<bool> revokeApiKey(
      Session session, int apiKeyId, int userId) async {
    try {
      final apiKey = await ApiKey.db.findFirstRow(
        session,
        where: (t) => t.id.equals(apiKeyId) & t.userId.equals(userId),
      );

      if (apiKey == null) return false;

      await ApiKey.db.updateRow(
        session,
        apiKey.copyWith(isActive: false),
      );

      return true;
    } catch (e) {
      print('Error revoking API key: $e');
      return false;
    }
  }

  /// Checks if an API key has specific permission
  static bool hasPermission(ApiKey apiKey, String permission) {
    final permissions = apiKey.permissions.split(',');
    return permissions.contains('*') || permissions.contains(permission);
  }
}
