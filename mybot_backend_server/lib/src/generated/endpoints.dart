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
import '../api_key_endpoint.dart' as _i2;
import '../auth_endpoint.dart' as _i3;
import '../chat_endpoint.dart' as _i4;
import '../greeting_endpoint.dart' as _i5;
import 'package:mybot_backend_server/src/generated/register_request.dart'
    as _i6;
import 'package:mybot_backend_server/src/generated/login_request.dart' as _i7;
import 'package:mybot_backend_server/src/generated/send_message_request.dart'
    as _i8;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i9;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'apiKey': _i2.ApiKeyEndpoint()
        ..initialize(
          server,
          'apiKey',
          null,
        ),
      'auth': _i3.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'chat': _i4.ChatEndpoint()
        ..initialize(
          server,
          'chat',
          null,
        ),
      'greeting': _i5.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['apiKey'] = _i1.EndpointConnector(
      name: 'apiKey',
      endpoint: endpoints['apiKey']!,
      methodConnectors: {
        'createApiKey': _i1.MethodConnector(
          name: 'createApiKey',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'permissions': _i1.ParameterDescription(
              name: 'permissions',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'expiresAt': _i1.ParameterDescription(
              name: 'expiresAt',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['apiKey'] as _i2.ApiKeyEndpoint).createApiKey(
            session,
            params['sessionToken'],
            params['name'],
            params['permissions'],
            expiresAt: params['expiresAt'],
          ),
        ),
        'getUserApiKeys': _i1.MethodConnector(
          name: 'getUserApiKeys',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['apiKey'] as _i2.ApiKeyEndpoint).getUserApiKeys(
            session,
            params['sessionToken'],
          ),
        ),
        'revokeApiKey': _i1.MethodConnector(
          name: 'revokeApiKey',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'apiKeyId': _i1.ParameterDescription(
              name: 'apiKeyId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['apiKey'] as _i2.ApiKeyEndpoint).revokeApiKey(
            session,
            params['sessionToken'],
            params['apiKeyId'],
          ),
        ),
        'validateApiKey': _i1.MethodConnector(
          name: 'validateApiKey',
          params: {
            'apiKey': _i1.ParameterDescription(
              name: 'apiKey',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['apiKey'] as _i2.ApiKeyEndpoint).validateApiKey(
            session,
            params['apiKey'],
          ),
        ),
      },
    );
    connectors['auth'] = _i1.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'register': _i1.MethodConnector(
          name: 'register',
          params: {
            'request': _i1.ParameterDescription(
              name: 'request',
              type: _i1.getType<_i6.RegisterRequest>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).register(
            session,
            params['request'],
          ),
        ),
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'request': _i1.ParameterDescription(
              name: 'request',
              type: _i1.getType<_i7.LoginRequest>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).login(
            session,
            params['request'],
          ),
        ),
        'logout': _i1.MethodConnector(
          name: 'logout',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).logout(
            session,
            params['sessionToken'],
          ),
        ),
        'refreshToken': _i1.MethodConnector(
          name: 'refreshToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).refreshToken(
            session,
            params['refreshToken'],
          ),
        ),
        'validateSession': _i1.MethodConnector(
          name: 'validateSession',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).validateSession(
            session,
            params['sessionToken'],
          ),
        ),
      },
    );
    connectors['chat'] = _i1.EndpointConnector(
      name: 'chat',
      endpoint: endpoints['chat']!,
      methodConnectors: {
        'createChatRoom': _i1.MethodConnector(
          name: 'createChatRoom',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['chat'] as _i4.ChatEndpoint).createChatRoom(
            session,
            params['sessionToken'],
            params['name'],
            params['description'],
          ),
        ),
        'getUserChatRooms': _i1.MethodConnector(
          name: 'getUserChatRooms',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['chat'] as _i4.ChatEndpoint).getUserChatRooms(
            session,
            params['sessionToken'],
          ),
        ),
        'sendMessage': _i1.MethodConnector(
          name: 'sendMessage',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'request': _i1.ParameterDescription(
              name: 'request',
              type: _i1.getType<_i8.SendMessageRequest>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['chat'] as _i4.ChatEndpoint).sendMessage(
            session,
            params['sessionToken'],
            params['request'],
          ),
        ),
        'getMessages': _i1.MethodConnector(
          name: 'getMessages',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'chatRoomId': _i1.ParameterDescription(
              name: 'chatRoomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['chat'] as _i4.ChatEndpoint).getMessages(
            session,
            params['sessionToken'],
            params['chatRoomId'],
            limit: params['limit'],
            offset: params['offset'],
          ),
        ),
        'joinChatRoom': _i1.MethodConnector(
          name: 'joinChatRoom',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'chatRoomId': _i1.ParameterDescription(
              name: 'chatRoomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['chat'] as _i4.ChatEndpoint).joinChatRoom(
            session,
            params['sessionToken'],
            params['chatRoomId'],
          ),
        ),
        'leaveChatRoom': _i1.MethodConnector(
          name: 'leaveChatRoom',
          params: {
            'sessionToken': _i1.ParameterDescription(
              name: 'sessionToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'chatRoomId': _i1.ParameterDescription(
              name: 'chatRoomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['chat'] as _i4.ChatEndpoint).leaveChatRoom(
            session,
            params['sessionToken'],
            params['chatRoomId'],
          ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['greeting'] as _i5.GreetingEndpoint).hello(
            session,
            params['name'],
          ),
        )
      },
    );
    modules['serverpod_auth'] = _i9.Endpoints()..initializeEndpoints(server);
  }
}
