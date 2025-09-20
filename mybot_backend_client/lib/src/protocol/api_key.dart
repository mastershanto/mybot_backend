/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class ApiKey implements _i1.SerializableModel {
  ApiKey._({
    this.id,
    required this.name,
    required this.keyHash,
    required this.userId,
    required this.permissions,
    required this.createdAt,
    this.expiresAt,
    this.lastUsedAt,
    required this.isActive,
  });

  factory ApiKey({
    int? id,
    required String name,
    required String keyHash,
    required int userId,
    required String permissions,
    required DateTime createdAt,
    DateTime? expiresAt,
    DateTime? lastUsedAt,
    required bool isActive,
  }) = _ApiKeyImpl;

  factory ApiKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApiKey(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      keyHash: jsonSerialization['keyHash'] as String,
      userId: jsonSerialization['userId'] as int,
      permissions: jsonSerialization['permissions'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      lastUsedAt: jsonSerialization['lastUsedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['lastUsedAt']),
      isActive: jsonSerialization['isActive'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String keyHash;

  int userId;

  String permissions;

  DateTime createdAt;

  DateTime? expiresAt;

  DateTime? lastUsedAt;

  bool isActive;

  /// Returns a shallow copy of this [ApiKey]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ApiKey copyWith({
    int? id,
    String? name,
    String? keyHash,
    int? userId,
    String? permissions,
    DateTime? createdAt,
    DateTime? expiresAt,
    DateTime? lastUsedAt,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'keyHash': keyHash,
      'userId': userId,
      'permissions': permissions,
      'createdAt': createdAt.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      if (lastUsedAt != null) 'lastUsedAt': lastUsedAt?.toJson(),
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApiKeyImpl extends ApiKey {
  _ApiKeyImpl({
    int? id,
    required String name,
    required String keyHash,
    required int userId,
    required String permissions,
    required DateTime createdAt,
    DateTime? expiresAt,
    DateTime? lastUsedAt,
    required bool isActive,
  }) : super._(
          id: id,
          name: name,
          keyHash: keyHash,
          userId: userId,
          permissions: permissions,
          createdAt: createdAt,
          expiresAt: expiresAt,
          lastUsedAt: lastUsedAt,
          isActive: isActive,
        );

  /// Returns a shallow copy of this [ApiKey]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ApiKey copyWith({
    Object? id = _Undefined,
    String? name,
    String? keyHash,
    int? userId,
    String? permissions,
    DateTime? createdAt,
    Object? expiresAt = _Undefined,
    Object? lastUsedAt = _Undefined,
    bool? isActive,
  }) {
    return ApiKey(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      keyHash: keyHash ?? this.keyHash,
      userId: userId ?? this.userId,
      permissions: permissions ?? this.permissions,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt is DateTime? ? expiresAt : this.expiresAt,
      lastUsedAt: lastUsedAt is DateTime? ? lastUsedAt : this.lastUsedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}
