# Chat Backend API - Serverpod

A comprehensive backend API for a chat application built with Serverpod, featuring user authentication, real-time messaging, secure API key management, and chat history storage.

## Features

### 🔐 User Authentication
- User registration and login
- Secure password hashing with salt
- Session-based authentication with JWT-like tokens
- Session refresh mechanism
- Password security best practices

### 💬 Real-time Messaging
- Create and manage chat rooms
- Send and receive messages in real-time
- Message history storage
- Support for different message types (text, image, file, system)
- User roles and permissions (admin, moderator, member)

### 🔑 API Key Management
- Create and manage API keys for external access
- Permission-based access control
- API key expiration and rotation
- Secure key hashing and validation

### 📊 Database Schema
- Users with profile management
- Chat rooms with member management
- Message history with full metadata
- Session management
- API key storage with permissions

## Database Schema

### Users Table
- `id`: Primary key
- `username`: Unique username
- `email`: Unique email address
- `passwordHash`: Securely hashed password with salt
- `createdAt`, `updatedAt`: Timestamps
- `isActive`: Account status

### Chat Rooms Table
- `id`: Primary key
- `name`: Room name
- `description`: Optional room description
- `createdBy`: User who created the room
- `createdAt`, `updatedAt`: Timestamps
- `isActive`: Room status

### Chat Messages Table
- `id`: Primary key
- `chatRoomId`: Reference to chat room
- `senderId`: Reference to user who sent message
- `content`: Message content
- `messageType`: Type of message (text, image, file, system)
- `timestamp`: When message was sent
- `editedAt`: When message was last edited (if applicable)
- `isDeleted`: Soft delete flag

### Chat Room Members Table
- `id`: Primary key
- `chatRoomId`: Reference to chat room
- `userId`: Reference to user
- `role`: User role in room (admin, moderator, member)
- `joinedAt`: When user joined
- `leftAt`: When user left (if applicable)

### User Sessions Table
- `id`: Primary key
- `userId`: Reference to user
- `sessionToken`: Unique session identifier
- `refreshToken`: Token for session refresh
- `createdAt`: Session creation time
- `expiresAt`: Session expiration time
- `lastAccessedAt`: Last access time
- `deviceInfo`: Optional device information
- `isActive`: Session status

### API Keys Table
- `id`: Primary key
- `name`: Human-readable key name
- `keyHash`: Hashed API key
- `userId`: Reference to user who owns the key
- `permissions`: Comma-separated list of permissions
- `createdAt`: Key creation time
- `expiresAt`: Optional expiration time
- `lastUsedAt`: Last usage time
- `isActive`: Key status

## API Endpoints

### Authentication Endpoints (`/auth`)

#### Register User
```
POST /auth/register
Content-Type: application/json

{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "securePassword123"
}
```

#### Login User
```
POST /auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "securePassword123"
}
```

#### Logout User
```
POST /auth/logout
Authorization: Bearer <session_token>
```

#### Refresh Token
```
POST /auth/refresh
Content-Type: application/json

{
  "refreshToken": "<refresh_token>"
}
```

### Chat Endpoints (`/chat`)

#### Create Chat Room
```
POST /chat/createChatRoom
Authorization: Bearer <session_token>
Content-Type: application/json

{
  "name": "General Discussion",
  "description": "Main chat room for general topics"
}
```

#### Get User's Chat Rooms
```
GET /chat/getUserChatRooms
Authorization: Bearer <session_token>
```

#### Send Message
```
POST /chat/sendMessage
Authorization: Bearer <session_token>
Content-Type: application/json

{
  "chatRoomId": 1,
  "content": "Hello everyone!",
  "messageType": "text"
}
```

#### Get Messages
```
GET /chat/getMessages
Authorization: Bearer <session_token>
Query Parameters:
- chatRoomId: Chat room ID
- limit: Number of messages (default: 50)
- offset: Pagination offset (default: 0)
```

#### Join Chat Room
```
POST /chat/joinChatRoom
Authorization: Bearer <session_token>
Content-Type: application/json

{
  "chatRoomId": 1
}
```

#### Leave Chat Room
```
POST /chat/leaveChatRoom
Authorization: Bearer <session_token>
Content-Type: application/json

{
  "chatRoomId": 1
}
```

### API Key Management (`/apiKey`)

#### Create API Key
```
POST /apiKey/createApiKey
Authorization: Bearer <session_token>
Content-Type: application/json

{
  "name": "Mobile App Key",
  "permissions": "chat:read,chat:write",
  "expiresAt": "2024-12-31T23:59:59Z"
}
```

#### Get User's API Keys
```
GET /apiKey/getUserApiKeys
Authorization: Bearer <session_token>
```

#### Revoke API Key
```
DELETE /apiKey/revokeApiKey
Authorization: Bearer <session_token>
Content-Type: application/json

{
  "apiKeyId": 1
}
```

## Authentication Methods

### Session Token Authentication
Include the session token in the Authorization header:
```
Authorization: Bearer <session_token>
```

### API Key Authentication
Include the API key in a custom header:
```
X-API-Key: <api_key>
```

## Real-time Features

The backend supports real-time messaging through Serverpod's built-in message streaming. When a message is sent to a chat room, all connected clients subscribed to that room will receive the message instantly.

### Subscribing to Chat Room Updates
```dart
// Client-side example
final stream = client.messages.stream('chat_room_1');
stream.listen((message) {
  // Handle incoming message
  print('New message: ${message.content}');
});
```

## Security Features

### Password Security
- Passwords are hashed using SHA-256 with unique salts
- Salts are generated using cryptographically secure random number generation
- Password hashes are stored with their salts for verification

### Session Management
- Sessions expire after 24 hours by default
- Refresh tokens are valid for 30 days
- Expired sessions are automatically cleaned up
- Device information can be stored for security auditing

### API Key Security
- API keys are hashed before storage
- Keys can have granular permissions
- Keys can be set to expire automatically
- Last usage time is tracked for monitoring

## Environment Setup

### Development Configuration
1. **Database**: PostgreSQL (configured in `config/development.yaml`)
2. **Cache**: Redis (optional, configured in `config/development.yaml`)
3. **Ports**:
   - API Server: 8080
   - Insights Server: 8081
   - Web Server: 8082
   - Database: 8090
   - Redis: 8091

### Required Environment Files

#### `config/passwords.yaml`
```yaml
shared:
  jwtSecret: 'jwt-secret-key-change-in-production-2024'
  apiKeySecret: 'api-key-secret-change-in-production-2024'

development:
  database: 'your-database-password'
  redis: 'your-redis-password'
  serviceSecret: 'your-service-secret'
```

## Installation & Setup

1. **Install Dependencies**
```bash
dart pub get
```

2. **Generate Protocol**
```bash
serverpod generate
```

3. **Create Database Migration**
```bash
serverpod create-migration
```

4. **Start Database (Docker)**
```bash
docker-compose up -d
```

5. **Run Migrations**
```bash
serverpod migrate
```

6. **Start Server**
```bash
dart run bin/main.dart
```

## Docker Support

The project includes Docker configuration for easy deployment:

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

## API Response Format

All API responses follow a consistent format:

### Success Response
```json
{
  "success": true,
  "data": { ... },
  "message": "Operation completed successfully"
}
```

### Error Response
```json
{
  "success": false,
  "error": "Error message",
  "code": "ERROR_CODE"
}
```

## Error Handling

The API includes comprehensive error handling:
- Input validation errors
- Authentication/authorization errors
- Database constraint violations
- Network and service errors
- Rate limiting (can be implemented)

## Performance Considerations

- Database indexes on frequently queried fields
- Connection pooling for database connections
- Caching strategies for frequently accessed data
- Message pagination for chat history
- Soft deletes for data retention

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the GitHub repository
- Check the Serverpod documentation: https://docs.serverpod.dev
- Join the Serverpod Discord community
