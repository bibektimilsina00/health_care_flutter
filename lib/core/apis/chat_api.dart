import 'package:health_care/app/routes/api_routes.dart';
import 'package:health_care/core/model/chat/chat_model.dart';
import 'base_api.dart';

class ChatApi extends BaseApi {
  ChatApi(super.apiClient);

  // Legacy method for old chat system
  Future<ChatMessageResponse> sendLegacyMessage({
    required int receiverId,
    required int consultationId,
    required String message,
    String messageType = 'text',
  }) async {
    return handleApiCall(() async {
      final data = {
        'receiver_id': receiverId,
        'consultation_id': consultationId,
        'message': message,
        'message_type': messageType,
      };

      final response = await apiClient.post(ApiRoutes.chatSend, data: data);
      return ChatMessageResponse.fromJson(response.data);
    }, errorMessage: 'Failed to send message');
  }

  // Enhanced method for new chat system
  Future<ChatMessageResponse> sendMessage({
    required String chatId,
    required String content,
    required MessageType messageType,
    String? replyToMessageId,
    String? fileUrl,
    Map<String, dynamic>? metadata,
  }) async {
    return handleApiCall(() async {
      final data = {
        'chat_id': chatId,
        'content': content,
        'message_type': messageType.name,
        if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
        if (fileUrl != null) 'file_url': fileUrl,
        if (metadata != null) 'metadata': metadata,
      };

      final response = await apiClient.post('/chat/send', data: data);
      return ChatMessageResponse.fromJson(response.data);
    }, errorMessage: 'Failed to send message');
  }

  Future<ChatHistoryResponse> getLegacyChatHistory(int consultationId) async {
    return handleApiCall(() async {
      final response = await apiClient.get(
        '${ApiRoutes.chatHistory}/$consultationId',
      );
      return ChatHistoryResponse.fromJson(response.data);
    }, errorMessage: 'Failed to get chat history');
  }

  Future<List<ChatRoomModel>> getChatRooms() async {
    return handleApiCall(() async {
      final response = await apiClient.get('/chat/rooms');
      final data = response.data['rooms'] as List;
      return data.map((item) => ChatRoomModel.fromJson(item)).toList();
    }, errorMessage: 'Failed to get chat rooms');
  }

  Future<void> markLegacyMessageAsRead(int messageId) async {
    return handleApiCall(() async {
      await apiClient.put('/chat/mark-read/$messageId');
    }, errorMessage: 'Failed to mark message as read');
  }

  Future<void> markAllMessagesAsRead(int consultationId) async {
    return handleApiCall(() async {
      await apiClient.put('/chat/mark-all-read/$consultationId');
    }, errorMessage: 'Failed to mark all messages as read');
  }

  Future<int> getUnreadMessageCount() async {
    return handleApiCall(() async {
      final response = await apiClient.get('/chat/unread-count');
      return response.data['count'] as int;
    }, errorMessage: 'Failed to get unread message count');
  }

  // Enhanced Chat API Methods
  Future<List<ChatConversationModel>> getConversations() async {
    return handleApiCall(() async {
      final response = await apiClient.get('/chat/conversations');
      final data = response.data['conversations'] as List;
      return data.map((item) => ChatConversationModel.fromJson(item)).toList();
    }, errorMessage: 'Failed to get conversations');
  }

  Future<List<AIBotModel>> getAIBots() async {
    return handleApiCall(() async {
      final response = await apiClient.get('/chat/ai-bots');
      final data = response.data['bots'] as List;
      return data.map((item) => AIBotModel.fromJson(item)).toList();
    }, errorMessage: 'Failed to get AI bots');
  }

  Future<List<ChatSearchResult>> searchMessages(String query) async {
    return handleApiCall(() async {
      final response = await apiClient.get(
        '/chat/search',
        queryParameters: {'query': query},
      );
      final data = response.data['results'] as List;
      return data.map((item) => ChatSearchResult.fromJson(item)).toList();
    }, errorMessage: 'Failed to search messages');
  }

  Future<ChatMessageResponse> sendEnhancedMessage({
    required String chatId,
    required String content,
    required String messageType,
    String? replyToMessageId,
    String? fileUrl,
    String? fileName,
    int? fileSize,
    String? thumbnailUrl,
    Map<String, dynamic>? metadata,
  }) async {
    return handleApiCall(() async {
      final data = {
        'chat_id': chatId,
        'content': content,
        'message_type': messageType,
        if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
        if (fileUrl != null) 'file_url': fileUrl,
        if (fileName != null) 'file_name': fileName,
        if (fileSize != null) 'file_size': fileSize,
        if (thumbnailUrl != null) 'thumbnail_url': thumbnailUrl,
        if (metadata != null) 'metadata': metadata,
      };

      final response = await apiClient.post('/chat/enhanced/send', data: data);
      return ChatMessageResponse.fromJson(response.data);
    }, errorMessage: 'Failed to send enhanced message');
  }

  Future<String> uploadFile({
    required String filePath,
    required String fileName,
    required String chatId,
  }) async {
    return handleApiCall(() async {
      // This would typically use multipart upload
      final response = await apiClient.post(
        '/chat/upload',
        data: {'file_path': filePath, 'file_name': fileName, 'chat_id': chatId},
      );
      return response.data['file_url'] as String;
    }, errorMessage: 'Failed to upload file');
  }

  Future<void> setTypingStatus({
    required String chatId,
    required bool isTyping,
  }) async {
    return handleApiCall(() async {
      await apiClient.post(
        '/chat/typing',
        data: {'chat_id': chatId, 'is_typing': isTyping},
      );
    }, errorMessage: 'Failed to set typing status');
  }

  // Additional methods for enhanced chat functionality
  Future<List<ChatMessageModel>> getChatHistory({
    required String chatId,
    int? limit,
    String? beforeMessageId,
  }) async {
    return handleApiCall(() async {
      final queryParams = <String, dynamic>{
        'limit': limit ?? 50,
        if (beforeMessageId != null) 'before_message_id': beforeMessageId,
      };

      final response = await apiClient.get(
        '/chat/$chatId/history',
        queryParameters: queryParams,
      );

      final data = response.data['messages'] as List;
      return data.map((item) => ChatMessageModel.fromJson(item)).toList();
    }, errorMessage: 'Failed to get chat history');
  }

  Future<void> deleteMessage(String messageId) async {
    return handleApiCall(() async {
      await apiClient.delete('/chat/message/$messageId');
    }, errorMessage: 'Failed to delete message');
  }

  Future<ChatMessageModel> editMessage(
    String messageId,
    String newContent,
  ) async {
    return handleApiCall(() async {
      final response = await apiClient.put(
        '/chat/message/$messageId',
        data: {'content': newContent},
      );
      return ChatMessageModel.fromJson(response.data['message']);
    }, errorMessage: 'Failed to edit message');
  }

  Future<void> markMessageAsDelivered(String messageId) async {
    return handleApiCall(() async {
      await apiClient.put('/chat/message/$messageId/delivered');
    }, errorMessage: 'Failed to mark message as delivered');
  }

  Future<void> markMessageAsRead(String messageId) async {
    return handleApiCall(() async {
      await apiClient.put('/chat/message/$messageId/read');
    }, errorMessage: 'Failed to mark message as read');
  }

  Future<void> muteConversation(String conversationId, bool mute) async {
    return handleApiCall(() async {
      await apiClient.put(
        '/chat/conversation/$conversationId/mute',
        data: {'muted': mute},
      );
    }, errorMessage: 'Failed to ${mute ? 'mute' : 'unmute'} conversation');
  }

  Future<void> archiveConversation(String conversationId, bool archive) async {
    return handleApiCall(
      () async {
        await apiClient.put(
          '/chat/conversation/$conversationId/archive',
          data: {'archived': archive},
        );
      },
      errorMessage:
          'Failed to ${archive ? 'archive' : 'unarchive'} conversation',
    );
  }
}
