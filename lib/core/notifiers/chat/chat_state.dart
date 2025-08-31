import 'package:health_care/core/model/chat/chat_model.dart';
import '../base_state.dart';

class ChatState extends BaseState {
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
  final Map<String, String> typingUsers; // userId -> userName
  final bool isTyping;

  // UI State
  final bool showEmojiPicker;
  final bool isRecordingAudio;
  final String? replyToMessageId;
  final List<String> selectedMessages;

  // File uploads
  final Map<String, double> uploadProgress; // messageId -> progress
  final List<String> pendingUploads;

  const ChatState({
    super.status = Status.initial,
    super.error,
    this.isConnected = false,
    this.currentChatId,
    this.messages = const [],
    this.lastMessage,
    this.hasMoreMessages = false,
    this.isLoadingMore = false,
    this.conversations = const [],
    this.archivedConversations = const [],
    this.pinnedConversations = const [],
    this.searchResults = const [],
    this.searchQuery,
    this.isSearching = false,
    this.aiBots = const [],
    this.activeAiBot,
    this.typingUsers = const {},
    this.isTyping = false,
    this.showEmojiPicker = false,
    this.isRecordingAudio = false,
    this.replyToMessageId,
    this.selectedMessages = const [],
    this.uploadProgress = const {},
    this.pendingUploads = const [],
  });

  static ChatState initial() => const ChatState();

  @override
  ChatState copyWith({
    Status? status,
    String? error,
    bool? isConnected,
    String? currentChatId,
    List<ChatMessageModel>? messages,
    ChatMessageModel? lastMessage,
    bool? hasMoreMessages,
    bool? isLoadingMore,
    List<ChatConversationModel>? conversations,
    List<ChatConversationModel>? archivedConversations,
    List<ChatConversationModel>? pinnedConversations,
    List<ChatSearchResult>? searchResults,
    String? searchQuery,
    bool? isSearching,
    List<AIBotModel>? aiBots,
    AIBotModel? activeAiBot,
    Map<String, String>? typingUsers,
    bool? isTyping,
    bool? showEmojiPicker,
    bool? isRecordingAudio,
    String? replyToMessageId,
    List<String>? selectedMessages,
    Map<String, double>? uploadProgress,
    List<String>? pendingUploads,
  }) {
    return ChatState(
      status: status ?? this.status,
      error: error ?? this.error,
      isConnected: isConnected ?? this.isConnected,
      currentChatId: currentChatId ?? this.currentChatId,
      messages: messages ?? this.messages,
      lastMessage: lastMessage ?? this.lastMessage,
      hasMoreMessages: hasMoreMessages ?? this.hasMoreMessages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      conversations: conversations ?? this.conversations,
      archivedConversations:
          archivedConversations ?? this.archivedConversations,
      pinnedConversations: pinnedConversations ?? this.pinnedConversations,
      searchResults: searchResults ?? this.searchResults,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearching: isSearching ?? this.isSearching,
      aiBots: aiBots ?? this.aiBots,
      activeAiBot: activeAiBot ?? this.activeAiBot,
      typingUsers: typingUsers ?? this.typingUsers,
      isTyping: isTyping ?? this.isTyping,
      showEmojiPicker: showEmojiPicker ?? this.showEmojiPicker,
      isRecordingAudio: isRecordingAudio ?? this.isRecordingAudio,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      selectedMessages: selectedMessages ?? this.selectedMessages,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      pendingUploads: pendingUploads ?? this.pendingUploads,
    );
  }

  @override
  List<Object?> get props => [
    ...super.props,
    isConnected,
    currentChatId,
    messages,
    lastMessage,
    hasMoreMessages,
    isLoadingMore,
    conversations,
    archivedConversations,
    pinnedConversations,
    searchResults,
    searchQuery,
    isSearching,
    aiBots,
    activeAiBot,
    typingUsers,
    isTyping,
    showEmojiPicker,
    isRecordingAudio,
    replyToMessageId,
    selectedMessages,
    uploadProgress,
    pendingUploads,
  ];

  // Helper getters
  @override
  bool get isLoading => status == Status.loading;
  bool get hasError => status == Status.error;
  @override
  bool get isSuccess => status == Status.success;

  List<ChatConversationModel> get activeConversations =>
      conversations.where((conv) => !conv.isArchived).toList();

  List<ChatConversationModel> get mutedConversations =>
      conversations.where((conv) => conv.isMuted).toList();

  int get totalUnreadCount => conversations
      .where((conv) => !conv.isMuted)
      .fold(0, (sum, conv) => sum + conv.unreadCount);

  bool get hasTypingUsers => typingUsers.isNotEmpty;

  String get typingText {
    final users = typingUsers.values.toList();
    if (users.isEmpty) return '';

    if (users.length == 1) {
      return '${users.first} is typing...';
    } else if (users.length == 2) {
      return '${users[0]} and ${users[1]} are typing...';
    } else {
      return 'Several people are typing...';
    }
  }

  bool get hasSelectedMessages => selectedMessages.isNotEmpty;

  bool get canDeleteSelectedMessages => selectedMessages.isNotEmpty;

  bool get hasActiveUploads => pendingUploads.isNotEmpty;
}
