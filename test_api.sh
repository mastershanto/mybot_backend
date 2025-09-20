#!/bin/bash

# Chat Backend API Test Script
# This script tests the basic functionality of the chat backend

BASE_URL="http://localhost:8080"
API_BASE="$BASE_URL"

echo "🚀 Testing Chat Backend API..."
echo "================================"

# Test server health
echo "📡 Testing server connectivity..."
if curl -s "$BASE_URL" > /dev/null; then
    echo "✅ Server is running on $BASE_URL"
else
    echo "❌ Server is not accessible. Please start the server first."
    echo "   Run: dart run bin/main.dart"
    exit 1
fi

echo ""
echo "📋 Available Endpoints:"
echo "   • POST /auth/register - Register new user"
echo "   • POST /auth/login - Login user"
echo "   • POST /auth/logout - Logout user"
echo "   • POST /auth/refresh - Refresh session token"
echo "   • POST /chat/createChatRoom - Create chat room"
echo "   • GET /chat/getUserChatRooms - Get user's chat rooms"
echo "   • POST /chat/sendMessage - Send message"
echo "   • GET /chat/getMessages - Get chat messages"
echo "   • POST /chat/joinChatRoom - Join chat room"
echo "   • POST /chat/leaveChatRoom - Leave chat room"
echo "   • POST /apiKey/createApiKey - Create API key"
echo "   • GET /apiKey/getUserApiKeys - Get user's API keys"
echo "   • DELETE /apiKey/revokeApiKey - Revoke API key"

echo ""
echo "🔗 Example Usage:"
echo ""
echo "# Register a new user"
echo "curl -X POST $API_BASE/auth/register \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{
    \"username\": \"testuser\",
    \"email\": \"test@example.com\",
    \"password\": \"securePassword123\"
  }'"

echo ""
echo "# Login user"
echo "curl -X POST $API_BASE/auth/login \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{
    \"email\": \"test@example.com\",
    \"password\": \"securePassword123\"
  }'"

echo ""
echo "# Create chat room (replace TOKEN with actual session token)"
echo "curl -X POST $API_BASE/chat/createChatRoom \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -H 'Authorization: Bearer TOKEN' \\"
echo "  -d '{
    \"name\": \"General Discussion\",
    \"description\": \"Main chat room\"
  }'"

echo ""
echo "# Send message (replace TOKEN and ROOM_ID)"
echo "curl -X POST $API_BASE/chat/sendMessage \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -H 'Authorization: Bearer TOKEN' \\"
echo "  -d '{
    \"chatRoomId\": ROOM_ID,
    \"content\": \"Hello everyone!\",
    \"messageType\": \"text\"
  }'"

echo ""
echo "📝 Notes:"
echo "   • Make sure PostgreSQL is running (docker-compose up -d)"
echo "   • Run database migrations (serverpod migrate)"
echo "   • Server should be started (dart run bin/main.dart)"
echo "   • Check logs for any authentication or database errors"

echo ""
echo "✨ Ready to test your chat backend!"
