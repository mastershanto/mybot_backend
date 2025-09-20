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
import 'greeting.dart' as _i2;
import 'api_key.dart' as _i3;
import 'auth_response.dart' as _i4;
import 'chat_message.dart' as _i5;
import 'chat_room.dart' as _i6;
import 'chat_room_member.dart' as _i7;
import 'login_request.dart' as _i8;
import 'member_role.dart' as _i9;
import 'message_type.dart' as _i10;
import 'register_request.dart' as _i11;
import 'send_message_request.dart' as _i12;
import 'user.dart' as _i13;
import 'user_session.dart' as _i14;
import 'package:mybot_backend_client/src/protocol/api_key.dart' as _i15;
import 'package:mybot_backend_client/src/protocol/chat_room.dart' as _i16;
import 'package:mybot_backend_client/src/protocol/chat_message.dart' as _i17;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i18;
export 'greeting.dart';
export 'api_key.dart';
export 'auth_response.dart';
export 'chat_message.dart';
export 'chat_room.dart';
export 'chat_room_member.dart';
export 'login_request.dart';
export 'member_role.dart';
export 'message_type.dart';
export 'register_request.dart';
export 'send_message_request.dart';
export 'user.dart';
export 'user_session.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Greeting) {
      return _i2.Greeting.fromJson(data) as T;
    }
    if (t == _i3.ApiKey) {
      return _i3.ApiKey.fromJson(data) as T;
    }
    if (t == _i4.AuthResponse) {
      return _i4.AuthResponse.fromJson(data) as T;
    }
    if (t == _i5.ChatMessage) {
      return _i5.ChatMessage.fromJson(data) as T;
    }
    if (t == _i6.ChatRoom) {
      return _i6.ChatRoom.fromJson(data) as T;
    }
    if (t == _i7.ChatRoomMember) {
      return _i7.ChatRoomMember.fromJson(data) as T;
    }
    if (t == _i8.LoginRequest) {
      return _i8.LoginRequest.fromJson(data) as T;
    }
    if (t == _i9.MemberRole) {
      return _i9.MemberRole.fromJson(data) as T;
    }
    if (t == _i10.MessageType) {
      return _i10.MessageType.fromJson(data) as T;
    }
    if (t == _i11.RegisterRequest) {
      return _i11.RegisterRequest.fromJson(data) as T;
    }
    if (t == _i12.SendMessageRequest) {
      return _i12.SendMessageRequest.fromJson(data) as T;
    }
    if (t == _i13.User) {
      return _i13.User.fromJson(data) as T;
    }
    if (t == _i14.UserSession) {
      return _i14.UserSession.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.ApiKey?>()) {
      return (data != null ? _i3.ApiKey.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AuthResponse?>()) {
      return (data != null ? _i4.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.ChatMessage?>()) {
      return (data != null ? _i5.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.ChatRoom?>()) {
      return (data != null ? _i6.ChatRoom.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.ChatRoomMember?>()) {
      return (data != null ? _i7.ChatRoomMember.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.LoginRequest?>()) {
      return (data != null ? _i8.LoginRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.MemberRole?>()) {
      return (data != null ? _i9.MemberRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.MessageType?>()) {
      return (data != null ? _i10.MessageType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.RegisterRequest?>()) {
      return (data != null ? _i11.RegisterRequest.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.SendMessageRequest?>()) {
      return (data != null ? _i12.SendMessageRequest.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i13.User?>()) {
      return (data != null ? _i13.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.UserSession?>()) {
      return (data != null ? _i14.UserSession.fromJson(data) : null) as T;
    }
    if (t == List<_i15.ApiKey>) {
      return (data as List).map((e) => deserialize<_i15.ApiKey>(e)).toList()
          as T;
    }
    if (t == List<_i16.ChatRoom>) {
      return (data as List).map((e) => deserialize<_i16.ChatRoom>(e)).toList()
          as T;
    }
    if (t == List<_i17.ChatMessage>) {
      return (data as List)
          .map((e) => deserialize<_i17.ChatMessage>(e))
          .toList() as T;
    }
    try {
      return _i18.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Greeting) {
      return 'Greeting';
    }
    if (data is _i3.ApiKey) {
      return 'ApiKey';
    }
    if (data is _i4.AuthResponse) {
      return 'AuthResponse';
    }
    if (data is _i5.ChatMessage) {
      return 'ChatMessage';
    }
    if (data is _i6.ChatRoom) {
      return 'ChatRoom';
    }
    if (data is _i7.ChatRoomMember) {
      return 'ChatRoomMember';
    }
    if (data is _i8.LoginRequest) {
      return 'LoginRequest';
    }
    if (data is _i9.MemberRole) {
      return 'MemberRole';
    }
    if (data is _i10.MessageType) {
      return 'MessageType';
    }
    if (data is _i11.RegisterRequest) {
      return 'RegisterRequest';
    }
    if (data is _i12.SendMessageRequest) {
      return 'SendMessageRequest';
    }
    if (data is _i13.User) {
      return 'User';
    }
    if (data is _i14.UserSession) {
      return 'UserSession';
    }
    className = _i18.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i2.Greeting>(data['data']);
    }
    if (dataClassName == 'ApiKey') {
      return deserialize<_i3.ApiKey>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i4.AuthResponse>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_i5.ChatMessage>(data['data']);
    }
    if (dataClassName == 'ChatRoom') {
      return deserialize<_i6.ChatRoom>(data['data']);
    }
    if (dataClassName == 'ChatRoomMember') {
      return deserialize<_i7.ChatRoomMember>(data['data']);
    }
    if (dataClassName == 'LoginRequest') {
      return deserialize<_i8.LoginRequest>(data['data']);
    }
    if (dataClassName == 'MemberRole') {
      return deserialize<_i9.MemberRole>(data['data']);
    }
    if (dataClassName == 'MessageType') {
      return deserialize<_i10.MessageType>(data['data']);
    }
    if (dataClassName == 'RegisterRequest') {
      return deserialize<_i11.RegisterRequest>(data['data']);
    }
    if (dataClassName == 'SendMessageRequest') {
      return deserialize<_i12.SendMessageRequest>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i13.User>(data['data']);
    }
    if (dataClassName == 'UserSession') {
      return deserialize<_i14.UserSession>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      data['className'] = dataClassName.substring(15);
      return _i18.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
