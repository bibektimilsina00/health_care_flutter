import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:health_care/core/apis/chat_api.dart';
import 'package:health_care/core/notifiers/base_notifier.dart';
import 'package:health_care/core/model/chat/chat_model.dart';
import 'package:health_care/app/services/websocket_service.dart';
import '../base_state.dart';
import 'chat_state.dart';

class ChatNotifier extends BaseNotifier<ChatState> {
  final ChatApi chatApi;
  final WebSocketService webSocketService;
  StreamSubscription? _messageSubscription;
  StreamSubscription? _typingSubscription;
  Timer? _typingTimer;

  ChatNotifier({required this.chatApi, required this.webSocketService})
    : super(ChatState.initial());

  // ============ Connection Management ============
  Future<void> connectToChat({required String chatId}) async {
    try {
      setLoading();

      await webSocketService.connect(
        consultationId: chatId,
        token: 'user-token', // Get from auth service
      );

      _setupMessageListeners();
      await loadChatHistory(chatId);

      updateState(
        state.copyWith(
          status: Status.success,
          isConnected: true,
          currentChatId: chatId,
        ),
      );
    } catch (e) {
      updateState(
        state.copyWith(
          status: Status.error,
          error: e.toString(),
          isConnected: false,
        ),
      );
    }
  }

  void _setupMessageListeners() {
    _messageSubscription = webSocketService.messageStream.listen(
      (messageData) => _handleIncomingMessage(messageData),
      onError: (error) => _handleConnectionError(error),
    );

    _typingSubscription = webSocketService.typingStream?.listen(
      (typingData) => _handleTypingIndicator(typingData),
    );
  }

  void _handleIncomingMessage(Map<String, dynamic> messageData) {
    try {
      final message = ChatMessageModel.fromJson(messageData);
      final updatedMessages = [...state.messages, message];

      updateState(
        state.copyWith(messages: updatedMessages, lastMessage: message),
      );

      _updateConversationWithNewMessage(message);
      _markMessageAsDelivered(message.id);
    } catch (e) {
      debugPrint('Error handling incoming message: $e');
    }
  }

  void _handleTypingIndicator(Map<String, dynamic> typingData) {
    final userId = typingData['user_id'] as String;
    final isTyping = typingData['is_typing'] as bool;
    final userName = typingData['user_name'] as String?;

    final updatedTyping = Map<String, String>.from(state.typingUsers);

    if (isTyping && userName != null) {
      updatedTyping[userId] = userName;
    } else {
      updatedTyping.remove(userId);
    }

    updateState(state.copyWith(typingUsers: updatedTyping));
  }

  void _handleConnectionError(dynamic error) {
    updateState(
      state.copyWith(
        status: Status.error,
        error: error.toString(),
        isConnected: false,
      ),
    );
  }

  // ============ Message Management ============
  Future<void> sendMessage({
    required String chatId,
    required String content,
    MessageType type = MessageType.text,
    String? replyToMessageId,
    File? file,
    Map<String, dynamic>? metadata,
  }) async {
    if (content.trim().isEmpty && file == null) return;

    final tempMessageId = DateTime.now().millisecondsSinceEpoch.toString();
    final tempMessage = ChatMessageModel(
      id: tempMessageId,
      senderId: 'current-user-id', // Get from auth service
      chatId: chatId,
      content: content,
      messageType: type,
      status: MessageStatus.sending,
      createdAt: DateTime.now(),
      senderName: 'You', // Get from auth service
      replyToMessageId: replyToMessageId,
      metadata: metadata,
    );

    // Add message to local state immediately
    final updatedMessages = [...state.messages, tempMessage];
    updateState(
      state.copyWith(messages: updatedMessages, lastMessage: tempMessage),
    );

    try {
      String? fileUrl;
      if (file != null) {
        fileUrl = await _uploadFile(file);
      }

      final response = await chatApi.sendMessage(
        chatId: chatId,
        content: content,
        messageType: type,
        replyToMessageId: replyToMessageId,
        fileUrl: fileUrl,
        metadata: metadata,
      );

      // Update message with server response
      final updatedMessage = tempMessage.copyWith(
        id: response.data.id.toString(),
        status: MessageStatus.sent,
        fileUrl: fileUrl,
      );

      _updateMessageInList(tempMessageId, updatedMessage);
    } catch (e) {
      // Mark message as failed
      final failedMessage = tempMessage.copyWith(status: MessageStatus.failed);
      _updateMessageInList(tempMessageId, failedMessage);

      updateState(
        state.copyWith(
          status: Status.error,
          error: 'Failed to send message: $e',
        ),
      );
    }
  }

  Future<void> sendAIMessage(String prompt) async {
    await sendMessage(
      chatId: 'ai-bot-chat',
      content: prompt,
      type: MessageType.text,
      metadata: {'isAIQuery': true},
    );

    // Simulate AI response
    _simulateAIResponse(prompt);
  }

  void _simulateAIResponse(String prompt) {
    Timer(const Duration(seconds: 2), () {
      final aiResponse = _generateAIResponse(prompt);
      final aiMessage = ChatMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        senderId: 'ai-bot',
        chatId: 'ai-bot-chat',
        content: aiResponse,
        messageType: MessageType.aiResponse,
        status: MessageStatus.delivered,
        createdAt: DateTime.now(),
        senderName: 'HealthAI Assistant',
        senderAvatar: '🤖',
      );

      final updatedMessages = [...state.messages, aiMessage];
      updateState(
        state.copyWith(messages: updatedMessages, lastMessage: aiMessage),
      );
    });
  }

  String _generateAIResponse(String prompt) {
    // Simple AI response simulation - replace with actual AI integration
    final responses = {
      'symptoms':
          'Based on your symptoms, I recommend consulting with a healthcare provider for proper diagnosis. Here are some general wellness tips...',
      'medication':
          'For medication questions, please consult your doctor or pharmacist. I can provide general information about drug interactions...',
      'appointment':
          'I can help you schedule an appointment. Would you like me to show available doctors in your area?',
      'emergency':
          'If this is a medical emergency, please call emergency services immediately. For non-emergency concerns...',
    };

    final lowerPrompt = prompt.toLowerCase();
    for (final key in responses.keys) {
      if (lowerPrompt.contains(key)) {
        return responses[key]!;
      }
    }

    return 'I understand your concern. As an AI health assistant, I can provide general health information, help schedule appointments, and answer basic medical questions. How can I assist you today?';
  }

  Future<String> _uploadFile(File file) async {
    // Implement file upload logic
    // For now, return a mock URL
    await Future.delayed(const Duration(seconds: 1));
    return 'https://example.com/uploads/${file.path.split('/').last}';
  }

  void _updateMessageInList(String tempId, ChatMessageModel updatedMessage) {
    final messageIndex = state.messages.indexWhere((msg) => msg.id == tempId);
    if (messageIndex != -1) {
      final updatedMessages = [...state.messages];
      updatedMessages[messageIndex] = updatedMessage;
      updateState(state.copyWith(messages: updatedMessages));
    }
  }

  void _updateConversationWithNewMessage(ChatMessageModel message) {
    final conversations = [...state.conversations];
    final conversationIndex = conversations.indexWhere(
      (conv) => conv.id == message.chatId,
    );

    if (conversationIndex != -1) {
      final updatedConversation = conversations[conversationIndex].copyWith(
        lastMessage: message,
        updatedAt: message.createdAt,
        unreadCount: conversations[conversationIndex].unreadCount + 1,
      );
      conversations[conversationIndex] = updatedConversation;
      updateState(state.copyWith(conversations: conversations));
    }
  }

  // ============ Chat History & Conversations ============
  Future<void> loadConversations() async {
    try {
      setLoading();
      final conversations = await chatApi.getConversations();
      updateState(
        state.copyWith(status: Status.success, conversations: conversations),
      );
    } catch (e) {
      updateState(state.copyWith(status: Status.error, error: e.toString()));
    }
  }

  Future<void> loadChatHistory(
    String chatId, {
    int? limit,
    String? beforeMessageId,
  }) async {
    try {
      final messages = await chatApi.getChatHistory(
        chatId: chatId,
        limit: limit ?? 50,
        beforeMessageId: beforeMessageId,
      );

      final allMessages = beforeMessageId != null
          ? [...messages, ...state.messages]
          : messages;

      updateState(
        state.copyWith(
          messages: allMessages,
          hasMoreMessages: messages.length == (limit ?? 50),
        ),
      );
    } catch (e) {
      updateState(
        state.copyWith(
          status: Status.error,
          error: 'Failed to load chat history: $e',
        ),
      );
    }
  }

  // ============ Search Functionality ============
  Future<void> searchMessages(String query) async {
    if (query.trim().isEmpty) {
      updateState(state.copyWith(searchResults: []));
      return;
    }

    try {
      final results = await chatApi.searchMessages(query);
      updateState(state.copyWith(searchResults: results));
    } catch (e) {
      updateState(
        state.copyWith(status: Status.error, error: 'Search failed: $e'),
      );
    }
  }

  void clearSearch() {
    updateState(state.copyWith(searchResults: []));
  }

  // ============ Typing Indicators ============
  void startTyping(String chatId) {
    webSocketService.sendTypingIndicator(chatId, true);

    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 3), () {
      stopTyping(chatId);
    });
  }

  void stopTyping(String chatId) {
    _typingTimer?.cancel();
    webSocketService.sendTypingIndicator(chatId, false);
  }

  // ============ Message Actions ============
  Future<void> deleteMessage(String messageId) async {
    try {
      await chatApi.deleteMessage(messageId);
      final updatedMessages = state.messages
          .where((msg) => msg.id != messageId)
          .toList();
      updateState(state.copyWith(messages: updatedMessages));
    } catch (e) {
      updateState(
        state.copyWith(
          status: Status.error,
          error: 'Failed to delete message: $e',
        ),
      );
    }
  }

  Future<void> editMessage(String messageId, String newContent) async {
    try {
      final updatedMessage = await chatApi.editMessage(messageId, newContent);
      _updateMessageInList(messageId, updatedMessage);
    } catch (e) {
      updateState(
        state.copyWith(
          status: Status.error,
          error: 'Failed to edit message: $e',
        ),
      );
    }
  }

  Future<void> _markMessageAsDelivered(String messageId) async {
    try {
      await chatApi.markMessageAsDelivered(messageId);
    } catch (e) {
      debugPrint('Failed to mark message as delivered: $e');
    }
  }

  Future<void> markMessageAsRead(String messageId) async {
    try {
      await chatApi.markMessageAsRead(messageId);

      final messageIndex = state.messages.indexWhere(
        (msg) => msg.id == messageId,
      );
      if (messageIndex != -1) {
        final updatedMessage = state.messages[messageIndex].copyWith(
          status: MessageStatus.read,
        );
        _updateMessageInList(messageId, updatedMessage);
      }
    } catch (e) {
      debugPrint('Failed to mark message as read: $e');
    }
  }

  // ============ AI Bots ============
  Future<void> loadAIBots() async {
    try {
      final bots = await chatApi.getAIBots();
      updateState(state.copyWith(aiBots: bots));
    } catch (e) {
      debugPrint('Failed to load AI bots: $e');
    }
  }

  // ============ Chat Settings ============
  Future<void> muteConversation(String conversationId, bool mute) async {
    try {
      await chatApi.muteConversation(conversationId, mute);
      _updateConversationProperty(
        conversationId,
        (conv) => conv.copyWith(isMuted: mute),
      );
    } catch (e) {
      updateState(
        state.copyWith(
          status: Status.error,
          error: 'Failed to ${mute ? 'mute' : 'unmute'} conversation: $e',
        ),
      );
    }
  }

  Future<void> archiveConversation(String conversationId, bool archive) async {
    try {
      await chatApi.archiveConversation(conversationId, archive);
      _updateConversationProperty(
        conversationId,
        (conv) => conv.copyWith(isArchived: archive),
      );
    } catch (e) {
      updateState(
        state.copyWith(
          status: Status.error,
          error:
              'Failed to ${archive ? 'archive' : 'unarchive'} conversation: $e',
        ),
      );
    }
  }

  void _updateConversationProperty(
    String conversationId,
    ChatConversationModel Function(ChatConversationModel) updater,
  ) {
    final conversations = [...state.conversations];
    final index = conversations.indexWhere((conv) => conv.id == conversationId);
    if (index != -1) {
      conversations[index] = updater(conversations[index]);
      updateState(state.copyWith(conversations: conversations));
    }
  }

  // ============ UI State Management ============
  void setReplyToMessage(String? messageId) {
    updateState(state.copyWith(replyToMessageId: messageId));
  }

  void toggleEmojiPicker() {
    updateState(state.copyWith(showEmojiPicker: !state.showEmojiPicker));
  }

  void selectMessage(String messageId) {
    final selectedMessages = [...state.selectedMessages];
    if (selectedMessages.contains(messageId)) {
      selectedMessages.remove(messageId);
    } else {
      selectedMessages.add(messageId);
    }
    updateState(state.copyWith(selectedMessages: selectedMessages));
  }

  void clearSelectedMessages() {
    updateState(state.copyWith(selectedMessages: []));
  }

  // ============ Cleanup ============
  @override
  void dispose() {
    _messageSubscription?.cancel();
    _typingSubscription?.cancel();
    _typingTimer?.cancel();
    webSocketService.disconnect();
    super.dispose();
  }
}

// Extension for copying ChatMessageModel with new properties
extension ChatMessageModelCopyWith on ChatMessageModel {
  ChatMessageModel copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? chatId,
    String? content,
    MessageType? messageType,
    MessageStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? senderName,
    String? senderAvatar,
    String? replyToMessageId,
    String? fileUrl,
    String? fileName,
    int? fileSize,
    String? thumbnailUrl,
    int? audioDuration,
    bool? isEdited,
    Map<String, dynamic>? metadata,
  }) {
    return ChatMessageModel(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      chatId: chatId ?? this.chatId,
      content: content ?? this.content,
      messageType: messageType ?? this.messageType,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      senderName: senderName ?? this.senderName,
      senderAvatar: senderAvatar ?? this.senderAvatar,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      fileUrl: fileUrl ?? this.fileUrl,
      fileName: fileName ?? this.fileName,
      fileSize: fileSize ?? this.fileSize,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      audioDuration: audioDuration ?? this.audioDuration,
      isEdited: isEdited ?? this.isEdited,
      metadata: metadata ?? this.metadata,
    );
  }
}

// Extension for copying ChatConversationModel with new properties
extension ChatConversationModelCopyWith on ChatConversationModel {
  ChatConversationModel copyWith({
    String? id,
    String? name,
    String? avatar,
    ChatType? type,
    List<String>? participantIds,
    ChatMessageModel? lastMessage,
    int? unreadCount,
    bool? isOnline,
    DateTime? lastSeen,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isMuted,
    bool? isArchived,
    bool? isPinned,
    Map<String, dynamic>? metadata,
  }) {
    return ChatConversationModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      type: type ?? this.type,
      participantIds: participantIds ?? this.participantIds,
      lastMessage: lastMessage ?? this.lastMessage,
      unreadCount: unreadCount ?? this.unreadCount,
      isOnline: isOnline ?? this.isOnline,
      lastSeen: lastSeen ?? this.lastSeen,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isMuted: isMuted ?? this.isMuted,
      isArchived: isArchived ?? this.isArchived,
      isPinned: isPinned ?? this.isPinned,
      metadata: metadata ?? this.metadata,
    );
  }
}
