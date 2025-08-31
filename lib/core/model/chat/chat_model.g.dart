// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMessageModel _$ChatMessageModelFromJson(Map<String, dynamic> json) =>
    ChatMessageModel(
      id: json['id'] as String,
      senderId: json['sender_id'] as String,
      receiverId: json['receiver_id'] as String?,
      chatId: json['chat_id'] as String,
      content: json['content'] as String,
      messageType: $enumDecode(_$MessageTypeEnumMap, json['message_type']),
      status: $enumDecode(_$MessageStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      senderName: json['sender_name'] as String,
      senderAvatar: json['sender_avatar'] as String?,
      replyToMessageId: json['reply_to'] as String?,
      fileUrl: json['file_url'] as String?,
      fileName: json['file_name'] as String?,
      fileSize: (json['file_size'] as num?)?.toInt(),
      thumbnailUrl: json['thumbnail_url'] as String?,
      audioDuration: (json['audio_duration'] as num?)?.toInt(),
      isEdited: json['is_edited'] as bool? ?? false,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChatMessageModelToJson(ChatMessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sender_id': instance.senderId,
      'receiver_id': instance.receiverId,
      'chat_id': instance.chatId,
      'content': instance.content,
      'message_type': _$MessageTypeEnumMap[instance.messageType]!,
      'status': _$MessageStatusEnumMap[instance.status]!,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'sender_name': instance.senderName,
      'sender_avatar': instance.senderAvatar,
      'reply_to': instance.replyToMessageId,
      'file_url': instance.fileUrl,
      'file_name': instance.fileName,
      'file_size': instance.fileSize,
      'thumbnail_url': instance.thumbnailUrl,
      'audio_duration': instance.audioDuration,
      'is_edited': instance.isEdited,
      'metadata': instance.metadata,
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.image: 'image',
  MessageType.file: 'file',
  MessageType.audio: 'audio',
  MessageType.video: 'video',
  MessageType.location: 'location',
  MessageType.aiResponse: 'aiResponse',
  MessageType.appointment: 'appointment',
  MessageType.prescription: 'prescription',
};

const _$MessageStatusEnumMap = {
  MessageStatus.sending: 'sending',
  MessageStatus.sent: 'sent',
  MessageStatus.delivered: 'delivered',
  MessageStatus.read: 'read',
  MessageStatus.failed: 'failed',
};

ChatMessageResponse _$ChatMessageResponseFromJson(Map<String, dynamic> json) =>
    ChatMessageResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: ChatMessageResponseData.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ChatMessageResponseToJson(
  ChatMessageResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

ChatMessageResponseData _$ChatMessageResponseDataFromJson(
  Map<String, dynamic> json,
) => ChatMessageResponseData(
  id: (json['id'] as num).toInt(),
  message: json['message'] as String,
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$ChatMessageResponseDataToJson(
  ChatMessageResponseData instance,
) => <String, dynamic>{
  'id': instance.id,
  'message': instance.message,
  'created_at': instance.createdAt,
};

ChatHistoryResponse _$ChatHistoryResponseFromJson(Map<String, dynamic> json) =>
    ChatHistoryResponse(
      messages: (json['messages'] as List<dynamic>)
          .map((e) => ChatMessageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCount: (json['total_count'] as num).toInt(),
    );

Map<String, dynamic> _$ChatHistoryResponseToJson(
  ChatHistoryResponse instance,
) => <String, dynamic>{
  'messages': instance.messages,
  'total_count': instance.totalCount,
};

ChatRoomModel _$ChatRoomModelFromJson(Map<String, dynamic> json) =>
    ChatRoomModel(
      id: (json['id'] as num).toInt(),
      consultationId: (json['consultation_id'] as num).toInt(),
      participantId: (json['participant_id'] as num).toInt(),
      participantName: json['participant_name'] as String,
      participantRole: json['participant_role'] as String,
      lastMessage: json['last_message'] as String?,
      lastMessageAt: json['last_message_at'] as String?,
      unreadCount: (json['unread_count'] as num).toInt(),
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$ChatRoomModelToJson(ChatRoomModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'consultation_id': instance.consultationId,
      'participant_id': instance.participantId,
      'participant_name': instance.participantName,
      'participant_role': instance.participantRole,
      'last_message': instance.lastMessage,
      'last_message_at': instance.lastMessageAt,
      'unread_count': instance.unreadCount,
      'is_active': instance.isActive,
    };

TypingIndicatorModel _$TypingIndicatorModelFromJson(
  Map<String, dynamic> json,
) => TypingIndicatorModel(
  consultationId: (json['consultation_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  userName: json['user_name'] as String,
  isTyping: json['is_typing'] as bool,
);

Map<String, dynamic> _$TypingIndicatorModelToJson(
  TypingIndicatorModel instance,
) => <String, dynamic>{
  'consultation_id': instance.consultationId,
  'user_id': instance.userId,
  'user_name': instance.userName,
  'is_typing': instance.isTyping,
};

ChatConversationModel _$ChatConversationModelFromJson(
  Map<String, dynamic> json,
) => ChatConversationModel(
  id: json['id'] as String,
  name: json['name'] as String,
  avatar: json['avatar'] as String?,
  type: $enumDecode(_$ChatTypeEnumMap, json['type']),
  participantIds: (json['participant_ids'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  lastMessage: json['last_message'] == null
      ? null
      : ChatMessageModel.fromJson(json['last_message'] as Map<String, dynamic>),
  unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
  isOnline: json['is_online'] as bool? ?? false,
  lastSeen: json['last_seen'] == null
      ? null
      : DateTime.parse(json['last_seen'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  isMuted: json['is_muted'] as bool? ?? false,
  isArchived: json['is_archived'] as bool? ?? false,
  isPinned: json['is_pinned'] as bool? ?? false,
  metadata: json['metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$ChatConversationModelToJson(
  ChatConversationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'avatar': instance.avatar,
  'type': _$ChatTypeEnumMap[instance.type]!,
  'participant_ids': instance.participantIds,
  'last_message': instance.lastMessage,
  'unread_count': instance.unreadCount,
  'is_online': instance.isOnline,
  'last_seen': instance.lastSeen?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'is_muted': instance.isMuted,
  'is_archived': instance.isArchived,
  'is_pinned': instance.isPinned,
  'metadata': instance.metadata,
};

const _$ChatTypeEnumMap = {
  ChatType.direct: 'direct',
  ChatType.group: 'group',
  ChatType.aiBot: 'aiBot',
  ChatType.emergency: 'emergency',
};

AIBotModel _$AIBotModelFromJson(Map<String, dynamic> json) => AIBotModel(
  id: json['id'] as String,
  name: json['name'] as String,
  avatar: json['avatar'] as String,
  description: json['description'] as String,
  specialty: json['specialty'] as String,
  capabilities: (json['capabilities'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  isActive: json['isActive'] as bool? ?? true,
);

Map<String, dynamic> _$AIBotModelToJson(AIBotModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'avatar': instance.avatar,
      'description': instance.description,
      'specialty': instance.specialty,
      'capabilities': instance.capabilities,
      'isActive': instance.isActive,
    };

ChatSearchResult _$ChatSearchResultFromJson(Map<String, dynamic> json) =>
    ChatSearchResult(
      messageId: json['messageId'] as String,
      chatId: json['chatId'] as String,
      content: json['content'] as String,
      senderName: json['senderName'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      highlightedContent: json['highlightedContent'] as String?,
    );

Map<String, dynamic> _$ChatSearchResultToJson(ChatSearchResult instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'chatId': instance.chatId,
      'content': instance.content,
      'senderName': instance.senderName,
      'timestamp': instance.timestamp.toIso8601String(),
      'highlightedContent': instance.highlightedContent,
    };
