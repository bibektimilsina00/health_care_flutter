import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'chat_model.g.dart';

enum MessageType {
  text,
  image,
  file,
  audio,
  video,
  location,
  aiResponse,
  appointment,
  prescription,
}

enum MessageStatus { sending, sent, delivered, read, failed }

enum ChatType { direct, group, aiBot, emergency }

@JsonSerializable()
class ChatMessageModel extends Equatable {
  final String id;

  @JsonKey(name: 'sender_id')
  final String senderId;

  @JsonKey(name: 'receiver_id')
  final String? receiverId;

  @JsonKey(name: 'chat_id')
  final String chatId;

  final String content;

  @JsonKey(name: 'message_type')
  final MessageType messageType;

  final MessageStatus status;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @JsonKey(name: 'sender_name')
  final String senderName;

  @JsonKey(name: 'sender_avatar')
  final String? senderAvatar;

  @JsonKey(name: 'reply_to')
  final String? replyToMessageId;

  @JsonKey(name: 'file_url')
  final String? fileUrl;

  @JsonKey(name: 'file_name')
  final String? fileName;

  @JsonKey(name: 'file_size')
  final int? fileSize;

  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;

  @JsonKey(name: 'audio_duration')
  final int? audioDuration;

  @JsonKey(name: 'is_edited')
  final bool isEdited;

  @JsonKey(name: 'metadata')
  final Map<String, dynamic>? metadata;

  const ChatMessageModel({
    required this.id,
    required this.senderId,
    this.receiverId,
    required this.chatId,
    required this.content,
    required this.messageType,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    required this.senderName,
    this.senderAvatar,
    this.replyToMessageId,
    this.fileUrl,
    this.fileName,
    this.fileSize,
    this.thumbnailUrl,
    this.audioDuration,
    this.isEdited = false,
    this.metadata,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    senderId,
    receiverId,
    chatId,
    content,
    messageType,
    status,
    createdAt,
    updatedAt,
    senderName,
    senderAvatar,
    replyToMessageId,
    fileUrl,
    fileName,
    fileSize,
    thumbnailUrl,
    audioDuration,
    isEdited,
    metadata,
  ];

  // Helper methods
  bool get isFromCurrentUser =>
      false; // Will be determined by comparing with current user ID
  bool get isDelivered =>
      status == MessageStatus.delivered || status == MessageStatus.read;
  bool get isRead => status == MessageStatus.read;
  bool get hasFile => fileUrl != null && fileUrl!.isNotEmpty;
  bool get isAiMessage => messageType == MessageType.aiResponse;
  bool get isReply => replyToMessageId != null;
}

@JsonSerializable()
class ChatMessageResponse extends Equatable {
  final bool success;
  final String message;
  final ChatMessageResponseData data;

  const ChatMessageResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ChatMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageResponseToJson(this);

  @override
  List<Object?> get props => [success, message, data];
}

@JsonSerializable()
class ChatMessageResponseData extends Equatable {
  final int id;
  final String message;

  @JsonKey(name: 'created_at')
  final String createdAt;

  const ChatMessageResponseData({
    required this.id,
    required this.message,
    required this.createdAt,
  });

  factory ChatMessageResponseData.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ChatMessageResponseDataToJson(this);

  @override
  List<Object?> get props => [id, message, createdAt];
}

@JsonSerializable()
class ChatHistoryResponse extends Equatable {
  final List<ChatMessageModel> messages;

  @JsonKey(name: 'total_count')
  final int totalCount;

  const ChatHistoryResponse({required this.messages, required this.totalCount});

  factory ChatHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$ChatHistoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ChatHistoryResponseToJson(this);

  @override
  List<Object?> get props => [messages, totalCount];
}

@JsonSerializable()
class ChatRoomModel extends Equatable {
  final int id;

  @JsonKey(name: 'consultation_id')
  final int consultationId;

  @JsonKey(name: 'participant_id')
  final int participantId;

  @JsonKey(name: 'participant_name')
  final String participantName;

  @JsonKey(name: 'participant_role')
  final String participantRole; // 'doctor' or 'patient'

  @JsonKey(name: 'last_message')
  final String? lastMessage;

  @JsonKey(name: 'last_message_at')
  final String? lastMessageAt;

  @JsonKey(name: 'unread_count')
  final int unreadCount;

  @JsonKey(name: 'is_active')
  final bool isActive;

  const ChatRoomModel({
    required this.id,
    required this.consultationId,
    required this.participantId,
    required this.participantName,
    required this.participantRole,
    this.lastMessage,
    this.lastMessageAt,
    required this.unreadCount,
    required this.isActive,
  });

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatRoomModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    consultationId,
    participantId,
    participantName,
    participantRole,
    lastMessage,
    lastMessageAt,
    unreadCount,
    isActive,
  ];
}

@JsonSerializable()
class TypingIndicatorModel extends Equatable {
  @JsonKey(name: 'consultation_id')
  final int consultationId;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'user_name')
  final String userName;

  @JsonKey(name: 'is_typing')
  final bool isTyping;

  const TypingIndicatorModel({
    required this.consultationId,
    required this.userId,
    required this.userName,
    required this.isTyping,
  });

  factory TypingIndicatorModel.fromJson(Map<String, dynamic> json) =>
      _$TypingIndicatorModelFromJson(json);

  Map<String, dynamic> toJson() => _$TypingIndicatorModelToJson(this);

  @override
  List<Object?> get props => [consultationId, userId, userName, isTyping];
}

// New comprehensive models for enhanced chat functionality

@JsonSerializable()
class ChatConversationModel extends Equatable {
  final String id;
  final String name;
  final String? avatar;
  final ChatType type;

  @JsonKey(name: 'participant_ids')
  final List<String> participantIds;

  @JsonKey(name: 'last_message')
  final ChatMessageModel? lastMessage;

  @JsonKey(name: 'unread_count')
  final int unreadCount;

  @JsonKey(name: 'is_online')
  final bool isOnline;

  @JsonKey(name: 'last_seen')
  final DateTime? lastSeen;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @JsonKey(name: 'is_muted')
  final bool isMuted;

  @JsonKey(name: 'is_archived')
  final bool isArchived;

  @JsonKey(name: 'is_pinned')
  final bool isPinned;

  final Map<String, dynamic>? metadata;

  const ChatConversationModel({
    required this.id,
    required this.name,
    this.avatar,
    required this.type,
    required this.participantIds,
    this.lastMessage,
    this.unreadCount = 0,
    this.isOnline = false,
    this.lastSeen,
    required this.createdAt,
    required this.updatedAt,
    this.isMuted = false,
    this.isArchived = false,
    this.isPinned = false,
    this.metadata,
  });

  factory ChatConversationModel.fromJson(Map<String, dynamic> json) =>
      _$ChatConversationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatConversationModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    name,
    avatar,
    type,
    participantIds,
    lastMessage,
    unreadCount,
    isOnline,
    lastSeen,
    createdAt,
    updatedAt,
    isMuted,
    isArchived,
    isPinned,
    metadata,
  ];

  String get lastMessageText {
    if (lastMessage == null) return 'No messages yet';

    switch (lastMessage!.messageType) {
      case MessageType.text:
      case MessageType.aiResponse:
        return lastMessage!.content;
      case MessageType.image:
        return '📷 Photo';
      case MessageType.file:
        return '📄 File';
      case MessageType.audio:
        return '🎵 Audio';
      case MessageType.video:
        return '🎥 Video';
      case MessageType.location:
        return '📍 Location';
      case MessageType.appointment:
        return '📅 Appointment';
      case MessageType.prescription:
        return '💊 Prescription';
    }
  }

  String get lastMessageTime {
    if (lastMessage == null) return '';

    final now = DateTime.now();
    final messageTime = lastMessage!.createdAt;
    final difference = now.difference(messageTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d';
    } else {
      return '${messageTime.day}/${messageTime.month}';
    }
  }
}

@JsonSerializable()
class AIBotModel extends Equatable {
  final String id;
  final String name;
  final String avatar;
  final String description;
  final String specialty;
  final List<String> capabilities;
  final bool isActive;

  const AIBotModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.description,
    required this.specialty,
    required this.capabilities,
    this.isActive = true,
  });

  factory AIBotModel.fromJson(Map<String, dynamic> json) =>
      _$AIBotModelFromJson(json);

  Map<String, dynamic> toJson() => _$AIBotModelToJson(this);

  @override
  List<Object?> get props => [
    id,
    name,
    avatar,
    description,
    specialty,
    capabilities,
    isActive,
  ];
}

@JsonSerializable()
class ChatSearchResult extends Equatable {
  final String messageId;
  final String chatId;
  final String content;
  final String senderName;
  final DateTime timestamp;
  final String? highlightedContent;

  const ChatSearchResult({
    required this.messageId,
    required this.chatId,
    required this.content,
    required this.senderName,
    required this.timestamp,
    this.highlightedContent,
  });

  factory ChatSearchResult.fromJson(Map<String, dynamic> json) =>
      _$ChatSearchResultFromJson(json);

  Map<String, dynamic> toJson() => _$ChatSearchResultToJson(this);

  @override
  List<Object?> get props => [
    messageId,
    chatId,
    content,
    senderName,
    timestamp,
    highlightedContent,
  ];
}
