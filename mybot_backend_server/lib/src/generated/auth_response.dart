/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'user.dart' as _i2;

abstract class AuthResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AuthResponse._({
    required this.success,
    required this.message,
    this.user,
    this.sessionToken,
    this.refreshToken,
  });

  factory AuthResponse({
    required bool success,
    required String message,
    _i2.User? user,
    String? sessionToken,
    String? refreshToken,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      success: jsonSerialization['success'] as bool,
      message: jsonSerialization['message'] as String,
      user: jsonSerialization['user'] == null
          ? null
          : _i2.User.fromJson(
              (jsonSerialization['user'] as Map<String, dynamic>)),
      sessionToken: jsonSerialization['sessionToken'] as String?,
      refreshToken: jsonSerialization['refreshToken'] as String?,
    );
  }

  bool success;

  String message;

  _i2.User? user;

  String? sessionToken;

  String? refreshToken;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AuthResponse copyWith({
    bool? success,
    String? message,
    _i2.User? user,
    String? sessionToken,
    String? refreshToken,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      if (user != null) 'user': user?.toJson(),
      if (sessionToken != null) 'sessionToken': sessionToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'success': success,
      'message': message,
      if (user != null) 'user': user?.toJsonForProtocol(),
      if (sessionToken != null) 'sessionToken': sessionToken,
      if (refreshToken != null) 'refreshToken': refreshToken,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required bool success,
    required String message,
    _i2.User? user,
    String? sessionToken,
    String? refreshToken,
  }) : super._(
          success: success,
          message: message,
          user: user,
          sessionToken: sessionToken,
          refreshToken: refreshToken,
        );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AuthResponse copyWith({
    bool? success,
    String? message,
    Object? user = _Undefined,
    Object? sessionToken = _Undefined,
    Object? refreshToken = _Undefined,
  }) {
    return AuthResponse(
      success: success ?? this.success,
      message: message ?? this.message,
      user: user is _i2.User? ? user : this.user?.copyWith(),
      sessionToken: sessionToken is String? ? sessionToken : this.sessionToken,
      refreshToken: refreshToken is String? ? refreshToken : this.refreshToken,
    );
  }
}
