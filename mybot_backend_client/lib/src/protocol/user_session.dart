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

abstract class UserSession implements _i1.SerializableModel {
  UserSession._({
    this.id,
    required this.userId,
    required this.sessionToken,
    this.refreshToken,
    required this.createdAt,
    required this.expiresAt,
    this.lastAccessedAt,
    this.deviceInfo,
    required this.isActive,
  });

  factory UserSession({
    int? id,
    required int userId,
    required String sessionToken,
    String? refreshToken,
    required DateTime createdAt,
    required DateTime expiresAt,
    DateTime? lastAccessedAt,
    String? deviceInfo,
    required bool isActive,
  }) = _UserSessionImpl;

  factory UserSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserSession(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      sessionToken: jsonSerialization['sessionToken'] as String,
      refreshToken: jsonSerialization['refreshToken'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      expiresAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      lastAccessedAt: jsonSerialization['lastAccessedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastAccessedAt']),
      deviceInfo: jsonSerialization['deviceInfo'] as String?,
      isActive: jsonSerialization['isActive'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String sessionToken;

  String? refreshToken;

  DateTime createdAt;

  DateTime expiresAt;

  DateTime? lastAccessedAt;

  String? deviceInfo;

  bool isActive;

  /// Returns a shallow copy of this [UserSession]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserSession copyWith({
    int? id,
    int? userId,
    String? sessionToken,
    String? refreshToken,
    DateTime? createdAt,
    DateTime? expiresAt,
    DateTime? lastAccessedAt,
    String? deviceInfo,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'sessionToken': sessionToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (lastAccessedAt != null) 'lastAccessedAt': lastAccessedAt?.toJson(),
      if (deviceInfo != null) 'deviceInfo': deviceInfo,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserSessionImpl extends UserSession {
  _UserSessionImpl({
    int? id,
    required int userId,
    required String sessionToken,
    String? refreshToken,
    required DateTime createdAt,
    required DateTime expiresAt,
    DateTime? lastAccessedAt,
    String? deviceInfo,
    required bool isActive,
  }) : super._(
          id: id,
          userId: userId,
          sessionToken: sessionToken,
          refreshToken: refreshToken,
          createdAt: createdAt,
          expiresAt: expiresAt,
          lastAccessedAt: lastAccessedAt,
          deviceInfo: deviceInfo,
          isActive: isActive,
        );

  /// Returns a shallow copy of this [UserSession]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserSession copyWith({
    Object? id = _Undefined,
    int? userId,
    String? sessionToken,
    Object? refreshToken = _Undefined,
    DateTime? createdAt,
    DateTime? expiresAt,
    Object? lastAccessedAt = _Undefined,
    Object? deviceInfo = _Undefined,
    bool? isActive,
  }) {
    return UserSession(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      sessionToken: sessionToken ?? this.sessionToken,
      refreshToken: refreshToken is String? ? refreshToken : this.refreshToken,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      lastAccessedAt:
          lastAccessedAt is DateTime? ? lastAccessedAt : this.lastAccessedAt,
      deviceInfo: deviceInfo is String? ? deviceInfo : this.deviceInfo,
      isActive: isActive ?? this.isActive,
    );
  }
}
