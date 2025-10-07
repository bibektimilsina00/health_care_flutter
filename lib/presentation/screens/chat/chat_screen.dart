import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import 'package:health_care/core/notifiers/chat/chat_notifier.dart';
import 'package:health_care/core/model/chat/chat_model.dart';
import 'package:health_care/presentation/widgets/chat/message_bubble.dart';
import 'package:health_care/presentation/widgets/chat/chat_input.dart';
import 'package:health_care/presentation/widgets/chat/typing_indicator.dart';
import 'package:health_care/presentation/widgets/chat/message_actions.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String chatName;
  final String? chatAvatar;
  final ChatType chatType;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.chatName,
    this.chatAvatar,
    this.chatType = ChatType.direct,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _messageController = TextEditingController();
  final FocusNode _messageFocusNode = FocusNode();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _showScrollToBottom = false;
  bool _isAtBottom = true;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _setupScrollListener();
    _connectToChat();

    _messageFocusNode.addListener(_onFocusChange);
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0.0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _animationController.forward();
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      final isAtBottom =
          _scrollController.offset >=
          _scrollController.position.maxScrollExtent - 100;

      if (_isAtBottom != isAtBottom) {
        setState(() => _isAtBottom = isAtBottom);
      }

      final showScrollButton = _scrollController.offset > 200;
      if (_showScrollToBottom != showScrollButton) {
        setState(() => _showScrollToBottom = showScrollButton);
      }

      // Load more messages when scrolled to top
      if (_scrollController.offset <= 0) {
        _loadMoreMessages();
      }
    });
  }

  void _connectToChat() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatNotifier>().connectToChat(chatId: widget.chatId);
    });
  }

  void _onFocusChange() {
    final chatNotifier = context.read<ChatNotifier>();
    if (_messageFocusNode.hasFocus) {
      chatNotifier.startTyping(widget.chatId);
      // Auto-scroll to bottom when keyboard appears
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToBottom(animate: true);
      });
    } else {
      chatNotifier.stopTyping(widget.chatId);
    }
  }

  void _loadMoreMessages() {
    final chatNotifier = context.read<ChatNotifier>();
    final state = chatNotifier.state;

    if (!state.isLoadingMore && state.hasMoreMessages) {
      final firstMessageId = state.messages.isNotEmpty
          ? state.messages.first.id
          : null;
      chatNotifier.loadChatHistory(
        widget.chatId,
        beforeMessageId: firstMessageId,
      );
    }
  }

  void _scrollToBottom({bool animate = true}) {
    if (_scrollController.hasClients) {
      if (animate) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      } else {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    }
  }

  void _sendMessage() {
    final content = _messageController.text.trim();
    if (content.isEmpty) return;

    final chatNotifier = context.read<ChatNotifier>();
    final replyToId = chatNotifier.state.replyToMessageId;

    chatNotifier.sendMessage(
      chatId: widget.chatId,
      content: content,
      replyToMessageId: replyToId,
    );

    _messageController.clear();
    _scrollToBottom();

    // Clear reply if set
    if (replyToId != null) {
      chatNotifier.setReplyToMessage(null);
    }
  }

  void _handleAttachment() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _buildAttachmentOptions(),
    );
  }

  Widget _buildAttachmentOptions() {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Title
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                child: Text(
                  'Send Attachment',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // Options grid
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildAttachmentOption(
                      theme: theme,
                      icon: Icons.camera_alt_rounded,
                      label: 'Camera',
                      color: Colors.pink,
                      onTap: () => _pickImage(ImageSource.camera),
                    ),
                    _buildAttachmentOption(
                      theme: theme,
                      icon: Icons.photo_library_rounded,
                      label: 'Gallery',
                      color: Colors.purple,
                      onTap: () => _pickImage(ImageSource.gallery),
                    ),
                    _buildAttachmentOption(
                      theme: theme,
                      icon: Icons.insert_drive_file_rounded,
                      label: 'Document',
                      color: Colors.blue,
                      onTap: _pickDocument,
                    ),
                    _buildAttachmentOption(
                      theme: theme,
                      icon: Icons.location_on_rounded,
                      label: 'Location',
                      color: Colors.green,
                      onTap: _shareLocation,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAttachmentOption({
    required ThemeData theme,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          onTap();
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 70,
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: color.withOpacity(0.2), width: 1),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 80);

    if (pickedFile != null) {
      _sendFileMessage(File(pickedFile.path), MessageType.image);
    }
  }

  Future<void> _pickDocument() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
    );

    if (result != null && result.files.single.path != null) {
      _sendFileMessage(File(result.files.single.path!), MessageType.file);
    }
  }

  Future<void> _shareLocation() async {
    // Implement location sharing
    final chatNotifier = context.read<ChatNotifier>();
    chatNotifier.sendMessage(
      chatId: widget.chatId,
      content: 'Shared location: Current Location',
      type: MessageType.location,
      metadata: {
        'latitude': 37.7749,
        'longitude': -122.4194,
        'address': 'San Francisco, CA, USA',
      },
    );
    _scrollToBottom();
  }

  void _sendFileMessage(File file, MessageType type) {
    final chatNotifier = context.read<ChatNotifier>();
    final fileName = file.path.split('/').last;

    chatNotifier.sendMessage(
      chatId: widget.chatId,
      content: fileName,
      type: type,
      file: file,
    );
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? theme.colorScheme.surface
          : theme.colorScheme.surfaceContainerLowest,
      appBar: _buildAppBar(),
      resizeToAvoidBottomInset: true, // Allow resizing when keyboard appears
      body: GestureDetector(
        onTap: () {
          // Hide keyboard when tapping outside
          FocusScope.of(context).unfocus();
        },
        child: Consumer<ChatNotifier>(
          builder: (context, chatNotifier, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          NotificationListener<ScrollNotification>(
                            onNotification: (ScrollNotification notification) {
                              // Hide keyboard when scrolling
                              if (notification is ScrollStartNotification) {
                                FocusScope.of(context).unfocus();
                              }
                              return false;
                            },
                            child: _buildMessagesList(chatNotifier),
                          ),
                          if (_showScrollToBottom) _buildScrollToBottomButton(),
                          if (chatNotifier.state.isLoadingMore)
                            _buildLoadingIndicator(),
                        ],
                      ),
                    ),
                    _buildTypingIndicator(chatNotifier),
                    _buildChatInput(chatNotifier),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: theme.colorScheme.surface,
      surfaceTintColor: theme.colorScheme.surfaceTint,
      elevation: 0,
      scrolledUnderElevation: 1,
      shadowColor: theme.colorScheme.shadow.withOpacity(0.1),
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(
          Icons.arrow_back_ios_new,
          color: theme.colorScheme.onSurface,
          size: 20,
        ),
        style: IconButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: theme.colorScheme.onSurface,
        ),
      ),
      title: Row(
        children: [
          Hero(
            tag: 'chat_avatar_${widget.chatId}',
            child: CircleAvatar(
              radius: 18,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: widget.chatAvatar != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        widget.chatAvatar!,
                        width: 36,
                        height: 36,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.person,
                          color: theme.colorScheme.onPrimaryContainer,
                          size: 18,
                        ),
                      ),
                    )
                  : widget.chatType == ChatType.aiBot
                  ? Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            theme.colorScheme.primary,
                            theme.colorScheme.secondary,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Center(
                        child: Text('🤖', style: TextStyle(fontSize: 16)),
                      ),
                    )
                  : Icon(
                      Icons.person,
                      color: theme.colorScheme.onPrimaryContainer,
                      size: 18,
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.chatName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Consumer<ChatNotifier>(
                  builder: (context, notifier, child) {
                    if (notifier.state.hasTypingUsers) {
                      return Row(
                        children: [
                          SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            notifier.state.typingText,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: widget.chatType == ChatType.aiBot
                                ? Colors.green
                                : theme.colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            widget.chatType == ChatType.aiBot
                                ? 'AI Assistant - Always here to help'
                                : 'Online',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.7,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        if (widget.chatType != ChatType.aiBot) ...[
          IconButton(
            onPressed: () => _showChatInfo(),
            icon: Icon(
              Icons.info_outline_rounded,
              color: theme.colorScheme.onSurface,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: theme.colorScheme.onSurface,
            ),
          ),
        ],
        IconButton(
          onPressed: () => _showChatSettings(),
          icon: Icon(
            Icons.more_vert_rounded,
            color: theme.colorScheme.onSurface,
          ),
          style: IconButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  Widget _buildMessagesList(ChatNotifier chatNotifier) {
    final messages = chatNotifier.state.messages;

    if (messages.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        MediaQuery.of(context).viewInsets.bottom > 0 ? 8 : 8,
      ),
      reverse: false, // Keep normal order for better UX
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: messages.length,
      physics: const BouncingScrollPhysics(), // Better scroll feel
      itemBuilder: (context, index) {
        final message = messages[index];
        final isLastMessage = index == messages.length - 1;
        final showAvatar = _shouldShowAvatar(messages, index);

        return Padding(
          padding: EdgeInsets.only(
            bottom: isLastMessage
                ? MediaQuery.of(context).viewInsets.bottom * 0.1
                : 0,
          ),
          child: MessageBubble(
            message: message,
            isLastMessage: isLastMessage,
            showAvatar: showAvatar,
            onLongPress: () => _showMessageActions(message),
            onReply: () => _replyToMessage(message),
            onTap: () => _onMessageTap(message),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(60),
            ),
            child: Icon(
              widget.chatType == ChatType.aiBot
                  ? Icons.smart_toy
                  : Icons.chat_bubble_outline,
              size: 60,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            widget.chatType == ChatType.aiBot
                ? 'Start chatting with AI Assistant'
                : 'No messages yet',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.chatType == ChatType.aiBot
                ? 'Ask me anything about your health!'
                : 'Send a message to start the conversation',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(ChatNotifier chatNotifier) {
    final state = chatNotifier.state;
    final typingUsersList = state.typingUsers.values.toList();

    if (typingUsersList.isEmpty && state.activeAiBot == null) {
      return const SizedBox.shrink();
    }

    return TypingIndicator(
      typingUsers: typingUsersList,
      isAITyping: state.activeAiBot != null,
    );
  }

  Widget _buildChatInput(ChatNotifier chatNotifier) {
    final theme = Theme.of(context);
    final state = chatNotifier.state;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outline.withOpacity(0.1),
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Reply preview
            if (state.replyToMessageId != null) _buildReplyPreview(state),

            // Chat input with keyboard-aware padding
            Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                12,
                16,
                keyboardHeight > 0 ? 12 : 16,
              ),
              child: ChatInput(
                controller: _messageController,
                focusNode: _messageFocusNode,
                onSend: _sendMessage,
                onAttachment: _handleAttachment,
                replyToMessage: state.replyToMessageId != null
                    ? _getReplyMessage(state.replyToMessageId!)
                    : null,
                onClearReply: () => chatNotifier.setReplyToMessage(null),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyPreview(chatState) {
    final theme = Theme.of(context);
    final replyMessage = _getReplyMessage(chatState.replyToMessageId!);

    if (replyMessage == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: theme.colorScheme.primary, width: 3),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.reply_rounded,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Replying to ${replyMessage.senderName}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _getPreviewText(replyMessage),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () =>
                context.read<ChatNotifier>().setReplyToMessage(null),
            icon: Icon(
              Icons.close_rounded,
              size: 18,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              padding: EdgeInsets.zero,
              minimumSize: const Size(32, 32),
            ),
          ),
        ],
      ),
    );
  }

  ChatMessageModel? _getReplyMessage(String messageId) {
    final messages = context.read<ChatNotifier>().state.messages;
    try {
      return messages.firstWhere((msg) => msg.id == messageId);
    } catch (e) {
      return null;
    }
  }

  String _getPreviewText(ChatMessageModel message) {
    switch (message.messageType) {
      case MessageType.image:
        return '📷 Photo';
      case MessageType.file:
        return '📎 ${message.fileName ?? 'File'}';
      case MessageType.audio:
        return '🎵 Voice message';
      case MessageType.video:
        return '🎥 Video';
      case MessageType.location:
        return '📍 Location';
      case MessageType.appointment:
        return '📅 Appointment';
      case MessageType.prescription:
        return '💊 Prescription';
      default:
        return message.content;
    }
  }

  Widget _buildScrollToBottomButton() {
    final theme = Theme.of(context);
    return Positioned(
      bottom: 16,
      right: 16,
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(16),
        shadowColor: theme.colorScheme.shadow.withOpacity(0.2),
        child: InkWell(
          onTap: () => _scrollToBottom(),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: theme.colorScheme.onPrimaryContainer,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    final theme = Theme.of(context);
    return Positioned(
      top: 16,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: theme.colorScheme.outline.withOpacity(0.2),
            ),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Loading more messages...',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _shouldShowAvatar(List<ChatMessageModel> messages, int index) {
    if (index == 0) return true;

    final currentMessage = messages[index];
    final previousMessage = messages[index - 1];

    return currentMessage.senderId != previousMessage.senderId;
  }

  void _onMessageTap(ChatMessageModel message) {
    // Handle message tap (e.g., show full image, play audio)
  }

  void _replyToMessage(ChatMessageModel message) {
    // Set reply state in notifier
    context.read<ChatNotifier>().setReplyToMessage(message.id);
    _messageFocusNode.requestFocus();
  }

  void _showMessageActions(ChatMessageModel message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => MessageActions(
        message: message,
        onReply: () => _replyToMessage(message),
        onDelete: () => _deleteMessage(message),
        onEdit: () => _editMessage(message),
        onCopy: () => _copyMessage(message),
      ),
    );
  }

  void _deleteMessage(ChatMessageModel message) {
    context.read<ChatNotifier>().deleteMessage(message.id);
  }

  void _editMessage(ChatMessageModel message) {
    // Show edit dialog
  }

  void _copyMessage(ChatMessageModel message) {
    Clipboard.setData(ClipboardData(text: message.content));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message copied to clipboard')),
    );
  }

  void _showChatInfo() {
    // Navigate to chat info screen
  }

  void _showChatSettings() {
    // Show chat settings bottom sheet
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    _messageController.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }
}
