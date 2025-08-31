# Healthcare Chat System - Complete Documentation

## Overview

The healthcare chat system is a comprehensive real-time messaging platform designed for healthcare providers and patients to communicate securely and efficiently. It includes AI-powered assistance, multimedia messaging, and advanced chat management features.

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                        Chat System Architecture                 │
├─────────────────────────────────────────────────────────────────┤
│ UI Layer:                                                      │
│   • Chat List Screen         • Chat Screen                    │
│   • AI Bots Screen           • Search Screen                  │
│   • Message Bubble Widget    • Chat Input Widget             │
│                                                               │
│ State Management:                                             │
│   • ChatNotifier (Provider)  • ChatState                     │
│   • GetIt Dependency Injection                               │
│                                                               │
│ Business Logic:                                               │
│   • ChatApi (REST)           • WebSocketService (Real-time)   │
│                                                               │
│ Data Models:                                                  │
│   • ChatMessageModel         • ChatConversationModel         │
│   • AIBotModel              • ChatSearchResult               │
└─────────────────────────────────────────────────────────────────┘
```

## Features

### 🚀 Core Features

#### 1. **Real-time Messaging**

- **WebSocket-based communication** for instant message delivery
- **Typing indicators** to show when users are composing messages
- **Message status indicators** (sending, sent, delivered, read)
- **Auto-reconnection** on connection loss

#### 2. **Multi-format Messages**

- **Text Messages**: Standard text communication
- **Images**: Photo sharing with thumbnails
- **Files**: Document sharing (PDF, Word, etc.)
- **Audio**: Voice messages with playback controls
- **Video**: Video sharing with preview
- **Location**: GPS location sharing
- **Appointment**: Schedule and share appointments
- **Prescription**: Medical prescription sharing

#### 3. **AI-Powered Chat**

- **AI Health Assistant**: 24/7 available health information
- **Multiple AI Bots**: Specialized bots for different medical specialties
- **Smart Responses**: Context-aware AI suggestions
- **Health Information**: Instant access to medical knowledge

#### 4. **Advanced Chat Management**

- **Chat Organization**: Active, Archived, and Pinned conversations
- **Search Functionality**: Search across all messages and conversations
- **Message Actions**: Reply, Edit, Delete, Copy
- **Conversation Controls**: Mute, Archive, Pin conversations

#### 5. **File Management**

- **File Upload**: Support for multiple file types
- **Progress Tracking**: Real-time upload progress
- **Thumbnail Generation**: Automatic thumbnails for images/videos
- **File Size Optimization**: Compression for efficient storage

### 🎨 UI/UX Features

#### 1. **Modern Interface**

- **Messenger-like Design**: Familiar chat interface
- **Theme Support**: Light and Dark mode compatibility
- **Responsive Layout**: Adapts to different screen sizes
- **Smooth Animations**: Fluid transitions and interactions

#### 2. **User Experience**

- **Pull-to-Refresh**: Update conversations
- **Infinite Scrolling**: Load chat history on demand
- **Smart Navigation**: Intuitive navigation between chats
- **Quick Actions**: Swipe actions for common tasks

## Data Models

### 1. **ChatMessageModel**

```dart
class ChatMessageModel {
  final String id;                    // Unique message identifier
  final String senderId;              // Message sender ID
  final String? receiverId;           // Message receiver ID
  final String chatId;                // Chat/Conversation ID
  final String content;               // Message text content
  final MessageType messageType;      // Type of message
  final MessageStatus status;         // Delivery status
  final DateTime createdAt;           // Message timestamp
  final String senderName;            // Sender display name
  final String? senderAvatar;         // Sender profile picture
  final String? replyToMessageId;     // ID of message being replied to
  final String? fileUrl;              // Attached file URL
  final String? fileName;             // Original file name
  final int? fileSize;                // File size in bytes
  final String? thumbnailUrl;         // Thumbnail for media
  final int? audioDuration;           // Audio length in seconds
  final bool isEdited;                // Whether message was edited
  final Map<String, dynamic>? metadata; // Additional data
}
```

#### Message Types:

- `text` - Regular text messages
- `image` - Photo/image sharing
- `file` - Document/file sharing
- `audio` - Voice messages
- `video` - Video sharing
- `location` - GPS location sharing
- `aiResponse` - AI-generated responses
- `appointment` - Appointment scheduling
- `prescription` - Medical prescriptions

#### Message Status:

- `sending` - Message being sent
- `sent` - Message sent to server
- `delivered` - Message delivered to recipient
- `read` - Message read by recipient
- `failed` - Message failed to send

### 2. **ChatConversationModel**

```dart
class ChatConversationModel {
  final String id;                    // Conversation identifier
  final String name;                  // Conversation display name
  final String? avatar;               // Conversation avatar/icon
  final ChatType type;                // Type of conversation
  final List<String> participantIds;  // All participants
  final ChatMessageModel? lastMessage; // Most recent message
  final int unreadCount;              // Unread message count
  final bool isOnline;                // Online status
  final DateTime? lastSeen;           // Last seen timestamp
  final DateTime createdAt;           // Creation timestamp
  final DateTime updatedAt;           // Last update timestamp
  final bool isMuted;                 // Mute notifications
  final bool isArchived;              // Archived status
  final bool isPinned;                // Pinned to top
  final Map<String, dynamic>? metadata; // Additional data
}
```

#### Chat Types:

- `direct` - One-on-one conversation
- `group` - Group conversation
- `aiBot` - AI assistant chat
- `emergency` - Emergency consultation

### 3. **AIBotModel**

```dart
class AIBotModel {
  final String id;                    // Bot identifier
  final String name;                  // Bot display name
  final String avatar;                // Bot avatar/icon
  final String description;           // Bot description
  final String specialty;             // Medical specialty
  final List<String> capabilities;    // Bot capabilities
  final bool isActive;                // Active status
}
```

### 4. **ChatSearchResult**

```dart
class ChatSearchResult {
  final String messageId;             // Found message ID
  final String chatId;                // Chat containing message
  final String content;               // Message content
  final String senderName;            // Message sender
  final DateTime timestamp;           // Message timestamp
  final String? highlightedContent;   // Highlighted search text
}
```

## API Endpoints

### 🔄 **Real-time Communication**

#### WebSocket Connection

- **Endpoint**: `ws://localhost:8000/ws/chat/{consultationId}?token={auth_token}`
- **Purpose**: Real-time message delivery and typing indicators
- **Events**:
  - `message` - New message received
  - `typing` - Typing indicator
  - `status_update` - Message status changes
  - `user_online` - User online status

#### WebSocket Methods:

```dart
// Connect to chat
await webSocketService.connect(
  consultationId: "chat_123",
  token: "auth_token"
);

// Send message
await webSocketService.sendMessage(
  message: "Hello!",
  messageType: "text"
);

// Send typing indicator
await webSocketService.sendTypingIndicator(
  chatId: "chat_123",
  isTyping: true
);
```

### 📡 **REST API Endpoints**

#### **Message Operations**

```dart
// Send message (Enhanced)
POST /chat/send
{
  "chat_id": "string",
  "content": "string",
  "message_type": "text|image|file|audio|video|location",
  "reply_to_message_id": "string?",
  "file_url": "string?",
  "metadata": "object?"
}

// Get chat history
GET /chat/{chat_id}/history?limit=50&before_message_id={message_id}

// Edit message
PUT /chat/message/{message_id}
{
  "content": "string"
}

// Delete message
DELETE /chat/message/{message_id}

// Mark as read
PUT /chat/message/{message_id}/read

// Mark as delivered
PUT /chat/message/{message_id}/delivered
```

#### **Conversation Management**

```dart
// Get all conversations
GET /chat/conversations

// Mute/Unmute conversation
PUT /chat/conversation/{conversation_id}/mute
{
  "muted": "boolean"
}

// Archive/Unarchive conversation
PUT /chat/conversation/{conversation_id}/archive
{
  "archived": "boolean"
}

// Search messages
GET /chat/search?query={search_term}
```

#### **AI Bot Operations**

```dart
// Get available AI bots
GET /chat/ai-bots

// Chat with AI bot
POST /chat/ai/send
{
  "bot_id": "string",
  "message": "string",
  "context": "object?"
}
```

#### **File Operations**

```dart
// Upload file
POST /chat/upload
multipart/form-data:
- file: File
- chat_id: string
- file_name: string

// Response:
{
  "file_url": "string",
  "thumbnail_url": "string?",
  "file_size": "number"
}
```

## State Management

### **ChatNotifier (Provider Pattern)**

The main state manager for chat functionality:

```dart
class ChatNotifier extends BaseNotifier<ChatState> {
  // Core message operations
  Future<void> sendMessage({
    required String chatId,
    required String content,
    required MessageType messageType,
    String? replyToMessageId,
    String? fileUrl,
    Map<String, dynamic>? metadata,
  });

  Future<void> loadConversations();
  Future<void> loadChatHistory(String chatId, {String? beforeMessageId});

  // Real-time features
  Future<void> connectToChat({required String chatId});
  void startTyping(String chatId);
  void stopTyping(String chatId);

  // AI functionality
  Future<void> loadAIBots();
  Future<void> sendAIMessage(String botId, String message);

  // Search functionality
  Future<void> searchMessages(String query);
  void clearSearch();

  // Message actions
  Future<void> replyToMessage(String messageId);
  Future<void> editMessage(String messageId, String newContent);
  Future<void> deleteMessage(String messageId);

  // Conversation management
  Future<void> muteConversation(String conversationId, bool mute);
  Future<void> archiveConversation(String conversationId, bool archive);
  Future<void> pinConversation(String conversationId, bool pin);

  // File operations
  Future<void> uploadFile({
    required String filePath,
    required String fileName,
    required String chatId,
  });

  // UI state management
  void toggleEmojiPicker();
  void selectMessage(String messageId);
  void clearSelectedMessages();
  void setReplyToMessage(String? messageId);
}
```

### **ChatState**

Complete state container for chat functionality:

```dart
class ChatState extends BaseState {
  // Connection status
  final bool isConnected;
  final String? currentChatId;

  // Messages
  final List<ChatMessageModel> messages;
  final ChatMessageModel? lastMessage;
  final bool hasMoreMessages;
  final bool isLoadingMore;

  // Conversations
  final List<ChatConversationModel> conversations;
  final List<ChatConversationModel> archivedConversations;
  final List<ChatConversationModel> pinnedConversations;

  // Search
  final List<ChatSearchResult> searchResults;
  final String? searchQuery;
  final bool isSearching;

  // AI Bots
  final List<AIBotModel> aiBots;
  final AIBotModel? activeAiBot;

  // Typing indicators
  final Map<String, String> typingUsers;
  final bool isTyping;

  // UI State
  final bool showEmojiPicker;
  final bool isRecordingAudio;
  final String? replyToMessageId;
  final List<String> selectedMessages;

  // File uploads
  final Map<String, double> uploadProgress;
  final List<String> pendingUploads;
}
```

## UI Components

### **📱 Screens**

#### 1. **ChatListScreen**

- **Location**: `lib/presentation/screens/chat/chat_list_screen.dart`
- **Features**:
  - Tabbed interface (Chats, Groups, Archived)
  - Conversation list with last message preview
  - Unread count badges
  - Pull-to-refresh
  - Search functionality
  - New chat floating action button

#### 2. **ChatScreen**

- **Location**: `lib/presentation/screens/chat/chat_screen.dart`
- **Features**:
  - Real-time messaging interface
  - Message bubbles with proper theming
  - Typing indicators
  - Message status indicators
  - File attachment options
  - Emoji picker support
  - Message actions (reply, edit, delete)

#### 3. **AIBotsScreen**

- **Location**: `lib/presentation/screens/chat/ai_bots_screen.dart`
- **Features**:
  - List of available AI assistants
  - Bot capabilities and specialties
  - Quick access to start AI conversations

#### 4. **ChatSearchScreen**

- **Location**: `lib/presentation/screens/chat/chat_search_screen.dart`
- **Features**:
  - Global message search
  - Search result highlighting
  - Navigate to original message
  - Filter by conversation or date

### **🧩 Widgets**

#### 1. **MessageBubble**

- **Location**: `lib/presentation/widgets/chat/message_bubble.dart`
- **Features**:
  - Messenger-like design
  - Proper theming (light/dark mode)
  - Support for all message types
  - Status indicators
  - Long press actions
  - Reply indicators

#### 2. **ChatInput**

- **Location**: `lib/presentation/widgets/chat/chat_input.dart`
- **Features**:
  - Multi-line text input
  - Attachment button
  - Emoji picker integration
  - Send button with proper theming
  - Reply UI when replying to messages

#### 3. **TypingIndicator**

- **Location**: `lib/presentation/widgets/chat/typing_indicator.dart`
- **Features**:
  - Animated dots
  - Multiple user support
  - Themed appearance
  - Auto-hide functionality

#### 4. **MessageActions**

- **Location**: `lib/presentation/widgets/chat/message_actions.dart`
- **Features**:
  - Context menu for messages
  - Reply, Edit, Delete, Copy actions
  - Share functionality
  - Themed modal design

## Configuration & Setup

### **Dependency Injection**

```dart
// lib/app/dependency_injection.dart
void setupLocator() {
  // API Services
  getIt.registerLazySingleton<ChatApi>(
    () => ChatApi(getIt<ApiClient>()),
  );

  // WebSocket Service
  getIt.registerLazySingleton<WebSocketService>(
    () => WebSocketService(),
  );

  // Chat Notifier
  getIt.registerLazySingleton<ChatNotifier>(
    () => ChatNotifier(
      chatApi: getIt<ChatApi>(),
      webSocketService: getIt<WebSocketService>(),
    ),
  );
}
```

### **Provider Setup**

```dart
// Usage in dashboard screens
ChangeNotifierProvider<ChatNotifier>(
  create: (_) => getIt<ChatNotifier>(),
  child: ChatListScreen(),
),
```

### **Required Dependencies**

```yaml
# pubspec.yaml
dependencies:
  provider: ^6.0.0
  get_it: ^7.2.0
  web_socket_channel: ^2.4.0
  file_picker: ^5.2.0
  image_picker: ^0.8.7
  emoji_picker_flutter: ^1.6.0
  json_annotation: ^4.8.0
  equatable: ^2.0.0

dev_dependencies:
  build_runner: ^2.4.0
  json_serializable: ^6.6.0
```

## Security Features

### **🔐 Authentication**

- **Token-based authentication** for API calls
- **WebSocket authentication** via token parameter
- **Automatic token refresh** on expiration
- **Secure file uploads** with authentication

### **🛡️ Data Protection**

- **Message encryption** in transit (WSS/HTTPS)
- **File upload validation** and sanitization
- **Rate limiting** on message sending
- **Content moderation** for inappropriate content

### **👤 User Privacy**

- **Read receipts** can be disabled
- **Typing indicators** can be turned off
- **Online status** privacy controls
- **Message deletion** (local and server)

## Performance Optimizations

### **📊 Message Loading**

- **Pagination** for chat history (50 messages per load)
- **Infinite scrolling** with lazy loading
- **Message caching** for offline access
- **Image/video thumbnails** for quick preview

### **🚀 Real-time Efficiency**

- **Connection pooling** for WebSockets
- **Automatic reconnection** with exponential backoff
- **Message queuing** for offline scenarios
- **Typing indicator debouncing** (500ms)

### **💾 Memory Management**

- **Message list virtualization** for large conversations
- **Image caching** with size limits
- **Automatic cleanup** of old conversations
- **Background task management**

## Error Handling

### **🚨 Connection Issues**

- **Automatic retry** for failed API calls
- **WebSocket reconnection** on connection loss
- **Offline mode** with message queuing
- **User-friendly error messages**

### **📤 Message Failures**

- **Failed message indicators** with retry options
- **Message queuing** for network issues
- **Duplicate message prevention**
- **File upload error recovery**

## Usage Examples

### **Basic Message Sending**

```dart
final chatNotifier = context.read<ChatNotifier>();

// Send text message
await chatNotifier.sendMessage(
  chatId: 'chat_123',
  content: 'Hello, how are you?',
  messageType: MessageType.text,
);

// Send image with caption
await chatNotifier.sendMessage(
  chatId: 'chat_123',
  content: 'Check out this X-ray',
  messageType: MessageType.image,
  fileUrl: 'https://example.com/image.jpg',
  metadata: {'caption': 'Patient X-ray results'},
);
```

### **AI Bot Interaction**

```dart
// Load available AI bots
await chatNotifier.loadAIBots();

// Send message to AI
await chatNotifier.sendAIMessage(
  'health_assistant',
  'What are the symptoms of diabetes?'
);
```

### **File Upload**

```dart
// Upload file
await chatNotifier.uploadFile(
  filePath: '/path/to/file.pdf',
  fileName: 'test_results.pdf',
  chatId: 'chat_123',
);
```

### **Search Messages**

```dart
// Search across all conversations
await chatNotifier.searchMessages('prescription');

// Access search results
final results = chatNotifier.state.searchResults;
```

## Testing

### **Unit Tests**

- **Model serialization/deserialization**
- **API client methods**
- **State management logic**
- **WebSocket message handling**

### **Integration Tests**

- **End-to-end message flow**
- **Real-time communication**
- **File upload/download**
- **Search functionality**

### **Widget Tests**

- **Message bubble rendering**
- **Chat input functionality**
- **Theme consistency**
- **Accessibility features**

## Future Enhancements

### **📋 Planned Features**

- **Voice/Video calling** integration
- **Screen sharing** for consultations
- **Message scheduling** for reminders
- **Chat templates** for common responses
- **Advanced file preview** (PDF, Office docs)
- **Message translation** for international users
- **Chat analytics** for healthcare providers
- **Integration with EMR systems**

### **🔧 Technical Improvements**

- **Push notifications** for new messages
- **Offline sync** with conflict resolution
- **End-to-end encryption** for messages
- **Message backup/export** functionality
- **Advanced search filters** (date, type, sender)
- **Chat themes** and customization
- **Message reactions** (emoji responses)
- **Chat moderation** tools for admins

## Troubleshooting

### **Common Issues**

1. **WebSocket Connection Failed**

   - Check network connectivity
   - Verify authentication token
   - Check server WebSocket endpoint

2. **Messages Not Sending**

   - Verify API endpoint availability
   - Check authentication status
   - Review message format and size limits

3. **File Upload Issues**

   - Check file size limits (usually 10MB)
   - Verify supported file types
   - Ensure proper permissions

4. **Real-time Updates Not Working**
   - Verify WebSocket connection status
   - Check for app backgrounding on mobile
   - Review network proxy settings

---

## Summary

The healthcare chat system provides a comprehensive, secure, and user-friendly messaging platform with the following key capabilities:

✅ **Real-time messaging** with WebSocket support  
✅ **AI-powered health assistance** with specialized bots  
✅ **Multi-format messaging** (text, images, files, audio, video)  
✅ **Advanced search** across all conversations  
✅ **Modern UI** with proper theming support  
✅ **File sharing** with progress tracking  
✅ **Message management** (edit, delete, reply)  
✅ **Conversation organization** (mute, archive, pin)  
✅ **Security features** with authentication and encryption  
✅ **Performance optimizations** for smooth user experience

The system is designed to scale and can be extended with additional features as needed for healthcare communication requirements.
