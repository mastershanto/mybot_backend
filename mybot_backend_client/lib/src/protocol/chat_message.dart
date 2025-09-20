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
import 'message_type.dart' as _i2;

abstract class ChatMessage implements _i1.SerializableModel {
  ChatMessage._({
    this.id,
    required this.chatRoomId,
    required this.senderId,
    required this.content,
    required this.messageType,
    required this.timestamp,
    this.editedAt,
    required this.isDeleted,
  });

  factory ChatMessage({
    int? id,
    required int chatRoomId,
    required int senderId,
    required String content,
    required _i2.MessageType messageType,
    required DateTime timestamp,
    DateTime? editedAt,
    required bool isDeleted,
  }) = _ChatMessageImpl;

  factory ChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatMessage(
      id: jsonSerialization['id'] as int?,
      chatRoomId: jsonSerialization['chatRoomId'] as int,
      senderId: jsonSerialization['senderId'] as int,
      content: jsonSerialization['content'] as String,
      messageType:
          _i2.MessageType.fromJson((jsonSerialization['messageType'] as int)),
      timestamp:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
      editedAt: jsonSerialization['editedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['editedAt']),
      isDeleted: jsonSerialization['isDeleted'] as bool,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int chatRoomId;

  int senderId;

  String content;

  _i2.MessageType messageType;

  DateTime timestamp;

  DateTime? editedAt;

  bool isDeleted;

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ChatMessage copyWith({
    int? id,
    int? chatRoomId,
    int? senderId,
    String? content,
    _i2.MessageType? messageType,
    DateTime? timestamp,
    DateTime? editedAt,
    bool? isDeleted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'chatRoomId': chatRoomId,
      'senderId': senderId,
      'content': content,
      'messageType': messageType.toJson(),
      'timestamp': timestamp.toJson(),
      if (editedAt != null) 'editedAt': editedAt?.toJson(),
      'isDeleted': isDeleted,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatMessageImpl extends ChatMessage {
  _ChatMessageImpl({
    int? id,
    required int chatRoomId,
    required int senderId,
    required String content,
    required _i2.MessageType messageType,
    required DateTime timestamp,
    DateTime? editedAt,
    required bool isDeleted,
  }) : super._(
          id: id,
          chatRoomId: chatRoomId,
          senderId: senderId,
          content: content,
          messageType: messageType,
          timestamp: timestamp,
          editedAt: editedAt,
          isDeleted: isDeleted,
        );

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ChatMessage copyWith({
    Object? id = _Undefined,
    int? chatRoomId,
    int? senderId,
    String? content,
    _i2.MessageType? messageType,
    DateTime? timestamp,
    Object? editedAt = _Undefined,
    bool? isDeleted,
  }) {
    return ChatMessage(
      id: id is int? ? id : this.id,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      senderId: senderId ?? this.senderId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
      timestamp: timestamp ?? this.timestamp,
      editedAt: editedAt is DateTime? ? editedAt : this.editedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }
}
