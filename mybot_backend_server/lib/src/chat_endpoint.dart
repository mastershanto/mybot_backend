import 'package:serverpod/serverpod.dart';
import 'generated/protocol.dart';
import 'services/auth_service.dart';

class ChatEndpoint extends Endpoint {
  /// Create a new chat roomdar
  Future<ChatRoom?> createChatRoom(
    Session session,
    String sessionToken,
    String name,
    String? description,
  ) async {
    try {
      // Validate user session
      final user = await AuthService.validateSession(session, sessionToken);
      if (user == null) {
        throw Exception('Invalid session');
      }

      final chatRoom = ChatRoom(
        name: name,
        description: description,
        createdBy: user.id!,
        createdAt: DateTime.now(),
        isActive: true,
      );

      final createdRoom = await ChatRoom.db.insertRow(session, chatRoom);

      // Add creator as admin member
      final member = ChatRoomMember(
        chatRoomId: createdRoom.id!,
        userId: user.id!,
        role: MemberRole.admin,
        joinedAt: DateTime.now(),
      );

      await ChatRoomMember.db.insertRow(session, member);

      return createdRoom;
    } catch (e) {
      print('Error creating chat room: $e');
      return null;
    }
  }

  /// Get user's chat rooms
  Future<List<ChatRoom>> getUserChatRooms(
      Session session, String sessionToken) async {
    try {
      // Validate user session
      final user = await AuthService.validateSession(session, sessionToken);
      if (user == null) {
        return [];
      }

      // Get chat rooms where user is a member
      final members = await ChatRoomMember.db.find(
        session,
        where: (t) => t.userId.equals(user.id!) & t.leftAt.equals(null),
      );

      final chatRoomIds = members.map((m) => m.chatRoomId).toSet();

      if (chatRoomIds.isEmpty) return [];

      final chatRooms = await ChatRoom.db.find(
        session,
        where: (t) => t.id.inSet(chatRoomIds) & t.isActive.equals(true),
      );

      return chatRooms;
    } catch (e) {
      print('Error getting user chat rooms: $e');
      return [];
    }
  }

  /// Send a message to a chat room
  Future<ChatMessage?> sendMessage(
    Session session,
    String sessionToken,
    SendMessageRequest request,
  ) async {
    try {
      // Validate user session
      final user = await AuthService.validateSession(session, sessionToken);
      if (user == null) {
        throw Exception('Invalid session');
      }

      // Check if user is a member of the chat room
      final membership = await ChatRoomMember.db.findFirstRow(
        session,
        where: (t) =>
            t.chatRoomId.equals(request.chatRoomId) &
            t.userId.equals(user.id!) &
            t.leftAt.equals(null),
      );

      if (membership == null) {
        throw Exception('User is not a member of this chat room');
      }

      final message = ChatMessage(
        chatRoomId: request.chatRoomId,
        senderId: user.id!,
        content: request.content,
        messageType: request.messageType,
        timestamp: DateTime.now(),
        isDeleted: false,
      );

      final createdMessage = await ChatMessage.db.insertRow(session, message);

      // Send real-time notification
      await session.messages.postMessage(
        'chat_room_${request.chatRoomId}',
        createdMessage,
      );

      return createdMessage;
    } catch (e) {
      print('Error sending message: $e');
      return null;
    }
  }

  /// Get messages from a chat room
  Future<List<ChatMessage>> getMessages(
    Session session,
    String sessionToken,
    int chatRoomId, {
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      // Validate user session
      final user = await AuthService.validateSession(session, sessionToken);
      if (user == null) {
        return [];
      }

      // Check if user is a member of the chat room
      final membership = await ChatRoomMember.db.findFirstRow(
        session,
        where: (t) =>
            t.chatRoomId.equals(chatRoomId) &
            t.userId.equals(user.id!) &
            t.leftAt.equals(null),
      );

      if (membership == null) {
        return [];
      }

      final messages = await ChatMessage.db.find(
        session,
        where: (t) =>
            t.chatRoomId.equals(chatRoomId) & t.isDeleted.equals(false),
        orderBy: (t) => t.timestamp,
        orderDescending: true,
        limit: limit,
        offset: offset,
      );

      return messages.reversed.toList();
    } catch (e) {
      print('Error getting messages: $e');
      return [];
    }
  }

  /// Join a chat room
  Future<bool> joinChatRoom(
    Session session,
    String sessionToken,
    int chatRoomId,
  ) async {
    try {
      // Validate user session
      final user = await AuthService.validateSession(session, sessionToken);
      if (user == null) {
        return false;
      }

      // Check if chat room exists and is active
      final chatRoom = await ChatRoom.db.findById(session, chatRoomId);
      if (chatRoom == null || !chatRoom.isActive) {
        return false;
      }

      // Check if user is already a member
      final existingMembership = await ChatRoomMember.db.findFirstRow(
        session,
        where: (t) =>
            t.chatRoomId.equals(chatRoomId) &
            t.userId.equals(user.id!) &
            t.leftAt.equals(null),
      );

      if (existingMembership != null) {
        return true; // Already a member
      }

      // Add user as member
      final member = ChatRoomMember(
        chatRoomId: chatRoomId,
        userId: user.id!,
        role: MemberRole.member,
        joinedAt: DateTime.now(),
      );

      await ChatRoomMember.db.insertRow(session, member);

      return true;
    } catch (e) {
      print('Error joining chat room: $e');
      return false;
    }
  }

  /// Leave a chat room
  Future<bool> leaveChatRoom(
    Session session,
    String sessionToken,
    int chatRoomId,
  ) async {
    try {
      // Validate user session
      final user = await AuthService.validateSession(session, sessionToken);
      if (user == null) {
        return false;
      }

      // Find membership
      final membership = await ChatRoomMember.db.findFirstRow(
        session,
        where: (t) =>
            t.chatRoomId.equals(chatRoomId) &
            t.userId.equals(user.id!) &
            t.leftAt.equals(null),
      );

      if (membership == null) {
        return false; // Not a member
      }

      // Update membership to mark as left
      await ChatRoomMember.db.updateRow(
        session,
        membership.copyWith(leftAt: DateTime.now()),
      );

      return true;
    } catch (e) {
      print('Error leaving chat room: $e');
      return false;
    }
  }
}
