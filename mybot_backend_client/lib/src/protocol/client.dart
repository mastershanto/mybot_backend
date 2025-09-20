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
import 'dart:async' as _i2;
import 'package:mybot_backend_client/src/protocol/api_key.dart' as _i3;
import 'package:mybot_backend_client/src/protocol/user.dart' as _i4;
import 'package:mybot_backend_client/src/protocol/auth_response.dart' as _i5;
import 'package:mybot_backend_client/src/protocol/register_request.dart' as _i6;
import 'package:mybot_backend_client/src/protocol/login_request.dart' as _i7;
import 'package:mybot_backend_client/src/protocol/chat_room.dart' as _i8;
import 'package:mybot_backend_client/src/protocol/chat_message.dart' as _i9;
import 'package:mybot_backend_client/src/protocol/send_message_request.dart'
    as _i10;
import 'package:mybot_backend_client/src/protocol/greeting.dart' as _i11;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i12;
import 'protocol.dart' as _i13;

/// {@category Endpoint}
class EndpointApiKey extends _i1.EndpointRef {
  EndpointApiKey(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'apiKey';

  /// Create a new API key for authenticated user
  _i2.Future<_i3.ApiKey?> createApiKey(
    String sessionToken,
    String name,
    String permissions, {
    DateTime? expiresAt,
  }) =>
      caller.callServerEndpoint<_i3.ApiKey?>(
        'apiKey',
        'createApiKey',
        {
          'sessionToken': sessionToken,
          'name': name,
          'permissions': permissions,
          'expiresAt': expiresAt,
        },
      );

  /// Get all API keys for authenticated user
  _i2.Future<List<_i3.ApiKey>> getUserApiKeys(String sessionToken) =>
      caller.callServerEndpoint<List<_i3.ApiKey>>(
        'apiKey',
        'getUserApiKeys',
        {'sessionToken': sessionToken},
      );

  /// Revoke an API key
  _i2.Future<bool> revokeApiKey(
    String sessionToken,
    int apiKeyId,
  ) =>
      caller.callServerEndpoint<bool>(
        'apiKey',
        'revokeApiKey',
        {
          'sessionToken': sessionToken,
          'apiKeyId': apiKeyId,
        },
      );

  /// Validate an API key (for testing purposes)
  _i2.Future<_i4.User?> validateApiKey(String apiKey) =>
      caller.callServerEndpoint<_i4.User?>(
        'apiKey',
        'validateApiKey',
        {'apiKey': apiKey},
      );
}

/// {@category Endpoint}
class EndpointAuth extends _i1.EndpointRef {
  EndpointAuth(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Register a new user
  _i2.Future<_i5.AuthResponse> register(_i6.RegisterRequest request) =>
      caller.callServerEndpoint<_i5.AuthResponse>(
        'auth',
        'register',
        {'request': request},
      );

  /// Login user
  _i2.Future<_i5.AuthResponse> login(_i7.LoginRequest request) =>
      caller.callServerEndpoint<_i5.AuthResponse>(
        'auth',
        'login',
        {'request': request},
      );

  /// Logout user
  _i2.Future<_i5.AuthResponse> logout(String sessionToken) =>
      caller.callServerEndpoint<_i5.AuthResponse>(
        'auth',
        'logout',
        {'sessionToken': sessionToken},
      );

  /// Refresh session token
  _i2.Future<_i5.AuthResponse> refreshToken(String refreshToken) =>
      caller.callServerEndpoint<_i5.AuthResponse>(
        'auth',
        'refreshToken',
        {'refreshToken': refreshToken},
      );

  /// Validate session token
  _i2.Future<_i4.User?> validateSession(String sessionToken) =>
      caller.callServerEndpoint<_i4.User?>(
        'auth',
        'validateSession',
        {'sessionToken': sessionToken},
      );
}

/// {@category Endpoint}
class EndpointChat extends _i1.EndpointRef {
  EndpointChat(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'chat';

  /// Create a new chat room
  _i2.Future<_i8.ChatRoom?> createChatRoom(
    String sessionToken,
    String name,
    String? description,
  ) =>
      caller.callServerEndpoint<_i8.ChatRoom?>(
        'chat',
        'createChatRoom',
        {
          'sessionToken': sessionToken,
          'name': name,
          'description': description,
        },
      );

  /// Get user's chat rooms
  _i2.Future<List<_i8.ChatRoom>> getUserChatRooms(String sessionToken) =>
      caller.callServerEndpoint<List<_i8.ChatRoom>>(
        'chat',
        'getUserChatRooms',
        {'sessionToken': sessionToken},
      );

  /// Send a message to a chat room
  _i2.Future<_i9.ChatMessage?> sendMessage(
    String sessionToken,
    _i10.SendMessageRequest request,
  ) =>
      caller.callServerEndpoint<_i9.ChatMessage?>(
        'chat',
        'sendMessage',
        {
          'sessionToken': sessionToken,
          'request': request,
        },
      );

  /// Get messages from a chat room
  _i2.Future<List<_i9.ChatMessage>> getMessages(
    String sessionToken,
    int chatRoomId, {
    required int limit,
    required int offset,
  }) =>
      caller.callServerEndpoint<List<_i9.ChatMessage>>(
        'chat',
        'getMessages',
        {
          'sessionToken': sessionToken,
          'chatRoomId': chatRoomId,
          'limit': limit,
          'offset': offset,
        },
      );

  /// Join a chat room
  _i2.Future<bool> joinChatRoom(
    String sessionToken,
    int chatRoomId,
  ) =>
      caller.callServerEndpoint<bool>(
        'chat',
        'joinChatRoom',
        {
          'sessionToken': sessionToken,
          'chatRoomId': chatRoomId,
        },
      );

  /// Leave a chat room
  _i2.Future<bool> leaveChatRoom(
    String sessionToken,
    int chatRoomId,
  ) =>
      caller.callServerEndpoint<bool>(
        'chat',
        'leaveChatRoom',
        {
          'sessionToken': sessionToken,
          'chatRoomId': chatRoomId,
        },
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i11.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i11.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    auth = _i12.Caller(client);
  }

  late final _i12.Caller auth;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i13.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    apiKey = EndpointApiKey(this);
    auth = EndpointAuth(this);
    chat = EndpointChat(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointApiKey apiKey;

  late final EndpointAuth auth;

  late final EndpointChat chat;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'apiKey': apiKey,
        'auth': auth,
        'chat': chat,
        'greeting': greeting,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup =>
      {'auth': modules.auth};
}
