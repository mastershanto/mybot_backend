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
import 'message_type.dart' as _i2;

abstract class SendMessageRequest
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SendMessageRequest._({
    required this.chatRoomId,
    required this.content,
    required this.messageType,
  });

  factory SendMessageRequest({
    required int chatRoomId,
    required String content,
    required _i2.MessageType messageType,
  }) = _SendMessageRequestImpl;

  factory SendMessageRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return SendMessageRequest(
      chatRoomId: jsonSerialization['chatRoomId'] as int,
      content: jsonSerialization['content'] as String,
      messageType:
          _i2.MessageType.fromJson((jsonSerialization['messageType'] as int)),
    );
  }

  int chatRoomId;

  String content;

  _i2.MessageType messageType;

  /// Returns a shallow copy of this [SendMessageRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SendMessageRequest copyWith({
    int? chatRoomId,
    String? content,
    _i2.MessageType? messageType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'chatRoomId': chatRoomId,
      'content': content,
      'messageType': messageType.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'chatRoomId': chatRoomId,
      'content': content,
      'messageType': messageType.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SendMessageRequestImpl extends SendMessageRequest {
  _SendMessageRequestImpl({
    required int chatRoomId,
    required String content,
    required _i2.MessageType messageType,
  }) : super._(
          chatRoomId: chatRoomId,
          content: content,
          messageType: messageType,
        );

  /// Returns a shallow copy of this [SendMessageRequest]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SendMessageRequest copyWith({
    int? chatRoomId,
    String? content,
    _i2.MessageType? messageType,
  }) {
    return SendMessageRequest(
      chatRoomId: chatRoomId ?? this.chatRoomId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
    );
  }
}
