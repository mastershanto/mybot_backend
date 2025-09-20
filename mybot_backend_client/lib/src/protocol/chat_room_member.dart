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
import 'member_role.dart' as _i2;

abstract class ChatRoomMember implements _i1.SerializableModel {
  ChatRoomMember._({
    this.id,
    required this.chatRoomId,
    required this.userId,
    required this.role,
    required this.joinedAt,
    this.leftAt,
  });

  factory ChatRoomMember({
    int? id,
    required int chatRoomId,
    required int userId,
    required _i2.MemberRole role,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) = _ChatRoomMemberImpl;

  factory ChatRoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatRoomMember(
      id: jsonSerialization['id'] as int?,
      chatRoomId: jsonSerialization['chatRoomId'] as int,
      userId: jsonSerialization['userId'] as int,
      role: _i2.MemberRole.fromJson((jsonSerialization['role'] as int)),
      joinedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int chatRoomId;

  int userId;

  _i2.MemberRole role;

  DateTime joinedAt;

  DateTime? leftAt;

  /// Returns a shallow copy of this [ChatRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ChatRoomMember copyWith({
    int? id,
    int? chatRoomId,
    int? userId,
    _i2.MemberRole? role,
    DateTime? joinedAt,
    DateTime? leftAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'chatRoomId': chatRoomId,
      'userId': userId,
      'role': role.toJson(),
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatRoomMemberImpl extends ChatRoomMember {
  _ChatRoomMemberImpl({
    int? id,
    required int chatRoomId,
    required int userId,
    required _i2.MemberRole role,
    required DateTime joinedAt,
    DateTime? leftAt,
  }) : super._(
          id: id,
          chatRoomId: chatRoomId,
          userId: userId,
          role: role,
          joinedAt: joinedAt,
          leftAt: leftAt,
        );

  /// Returns a shallow copy of this [ChatRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ChatRoomMember copyWith({
    Object? id = _Undefined,
    int? chatRoomId,
    int? userId,
    _i2.MemberRole? role,
    DateTime? joinedAt,
    Object? leftAt = _Undefined,
  }) {
    return ChatRoomMember(
      id: id is int? ? id : this.id,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is DateTime? ? leftAt : this.leftAt,
    );
  }
}
