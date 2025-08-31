import 'package:flutter/material.dart';
import 'package:health_care/core/model/chat/chat_model.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessageModel message;
  final bool isLastMessage;
  final bool showAvatar;
  final VoidCallback? onLongPress;
  final VoidCallback? onReply;
  final VoidCallback? onTap;

  const MessageBubble({
    super.key,
    required this.message,
    this.isLastMessage = false,
    this.showAvatar = true,
    this.onLongPress,
    this.onReply,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isFromMe =
        message.senderId ==
        'current-user-id'; // Replace with actual user ID check
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(
        bottom: isLastMessage ? 16 : 4,
        top: showAvatar ? 8 : 2,
        left: isFromMe ? 80 : 16,
        right: isFromMe ? 16 : 80,
      ),
      child: Row(
        mainAxisAlignment: isFromMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isFromMe && showAvatar) ...[
            _buildAvatar(theme),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: GestureDetector(
              onTap: onTap,
              onLongPress: onLongPress,
              child: Column(
                crossAxisAlignment: isFromMe
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  if (!isFromMe && showAvatar)
                    Padding(
                      padding: const EdgeInsets.only(left: 12, bottom: 4),
                      child: Text(
                        message.senderName,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: theme.colorScheme.onSurface.withOpacity(0.7),
                        ),
                      ),
                    ),
                  if (message.replyToMessageId != null)
                    _buildReplyIndicator(theme, isDark),
                  _buildMessageContent(context, isFromMe, isDark),
                  _buildMessageStatus(context, isFromMe, isDark),
                ],
              ),
            ),
          ),
          if (isFromMe && showAvatar) ...[
            const SizedBox(width: 8),
            _buildAvatar(theme),
          ],
        ],
      ),
    );
  }

  Widget _buildAvatar(ThemeData theme) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
      child: message.messageType == MessageType.aiResponse
          ? const Text('🤖', style: TextStyle(fontSize: 12))
          : Text(
              message.senderName.isNotEmpty
                  ? message.senderName[0].toUpperCase()
                  : 'U',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
    );
  }

  Widget _buildReplyIndicator(ThemeData theme, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark
            ? theme.colorScheme.surfaceContainerHighest.withOpacity(0.8)
            : theme.colorScheme.surfaceContainerHigh,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.reply,
            size: 16,
            color: theme.colorScheme.onSurface.withOpacity(0.6),
          ),
          const SizedBox(width: 4),
          Text(
            'Reply to message',
            style: TextStyle(
              fontSize: 12,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(
    BuildContext context,
    bool isFromMe,
    bool isDark,
  ) {
    final theme = Theme.of(context);
    final bubbleColor = _getBubbleColor(theme, isFromMe, isDark);
    final textColor = _getTextColor(theme, isFromMe, isDark);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bubbleColor,
        borderRadius: _getBorderRadius(isFromMe),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.15 : 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (message.messageType == MessageType.aiResponse)
            _buildAIIndicator(theme),
          _buildContentByType(textColor),
          if (message.isEdited)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Edited',
                style: TextStyle(
                  fontSize: 10,
                  color: textColor.withOpacity(0.6),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAIIndicator(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🤖', style: TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text(
            'AI Assistant',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentByType(Color textColor) {
    switch (message.messageType) {
      case MessageType.text:
      case MessageType.aiResponse:
        return Text(
          message.content,
          style: TextStyle(fontSize: 14, color: textColor, height: 1.4),
        );
      case MessageType.image:
        return _buildImageContent(textColor);
      case MessageType.file:
        return _buildFileContent(textColor);
      case MessageType.audio:
        return _buildAudioContent(textColor);
      case MessageType.video:
        return _buildVideoContent(textColor);
      case MessageType.location:
        return _buildLocationContent(textColor);
      case MessageType.appointment:
        return _buildAppointmentContent(textColor);
      case MessageType.prescription:
        return _buildPrescriptionContent(textColor);
    }
  }

  Widget _buildImageContent(Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (message.fileUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              message.fileUrl!,
              width: 200,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 200,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.broken_image, size: 48),
              ),
            ),
          ),
        if (message.content.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            message.content,
            style: TextStyle(fontSize: 14, color: textColor),
          ),
        ],
      ],
    );
  }

  Widget _buildFileContent(Color textColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: textColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.description, color: textColor, size: 24),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message.fileName ?? message.content,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (message.fileSize != null)
                Text(
                  _formatFileSize(message.fileSize!),
                  style: TextStyle(
                    fontSize: 12,
                    color: textColor.withOpacity(0.7),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAudioContent(Color textColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: textColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(Icons.play_arrow, color: textColor, size: 20),
        ),
        const SizedBox(width: 8),
        Container(
          width: 100,
          height: 4,
          decoration: BoxDecoration(
            color: textColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: 0.3,
            child: Container(
              decoration: BoxDecoration(
                color: textColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          message.metadata?['duration'] ?? '0:30',
          style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.7)),
        ),
      ],
    );
  }

  Widget _buildVideoContent(Color textColor) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 200,
            height: 120,
            color: Colors.black12,
            child: message.fileUrl != null
                ? Image.network(
                    message.fileUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.videocam, size: 48),
                  )
                : const Icon(Icons.videocam, size: 48),
          ),
        ),
        Positioned.fill(
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.play_arrow,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationContent(Color textColor) {
    return Container(
      width: 200,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_on, color: textColor, size: 32),
          const SizedBox(height: 8),
          Text(
            'Shared Location',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentContent(Color textColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: textColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.calendar_today, color: textColor, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Appointment Scheduled',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
              Text(
                message.metadata?['appointmentDate'] ?? 'Date not specified',
                style: TextStyle(
                  fontSize: 12,
                  color: textColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrescriptionContent(Color textColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: textColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.medical_services, color: textColor, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Prescription',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
              Text(
                message.metadata?['prescriptionDetails'] ?? 'View details',
                style: TextStyle(
                  fontSize: 12,
                  color: textColor.withOpacity(0.7),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMessageStatus(BuildContext context, bool isFromMe, bool isDark) {
    if (!isFromMe) return const SizedBox.shrink();

    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            _formatTime(message.createdAt),
            style: TextStyle(
              fontSize: 10,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(width: 4),
          _buildStatusIcon(theme),
        ],
      ),
    );
  }

  Widget _buildStatusIcon(ThemeData theme) {
    final color = theme.colorScheme.onSurface.withOpacity(0.6);

    switch (message.status) {
      case MessageStatus.sending:
        return SizedBox(
          width: 12,
          height: 12,
          child: CircularProgressIndicator(strokeWidth: 1.5, color: color),
        );
      case MessageStatus.sent:
        return Icon(Icons.check, size: 12, color: color);
      case MessageStatus.delivered:
        return Icon(Icons.done_all, size: 12, color: color);
      case MessageStatus.read:
        return Icon(Icons.done_all, size: 12, color: theme.colorScheme.primary);
      case MessageStatus.failed:
        return Icon(Icons.error_outline, size: 12, color: Colors.red);
    }
  }

  Color _getBubbleColor(ThemeData theme, bool isFromMe, bool isDark) {
    final colorScheme = theme.colorScheme;

    if (message.messageType == MessageType.aiResponse) {
      return isDark
          ? colorScheme.primaryContainer.withOpacity(0.3)
          : colorScheme.primaryContainer.withOpacity(0.1);
    }

    if (isFromMe) {
      // User's messages - Messenger-like blue gradient effect
      return isDark ? colorScheme.primary : colorScheme.primary;
    } else {
      // Received messages - subtle background matching theme
      return isDark
          ? colorScheme.surfaceContainerHighest
          : colorScheme.surfaceContainerHigh;
    }
  }

  Color _getTextColor(ThemeData theme, bool isFromMe, bool isDark) {
    final colorScheme = theme.colorScheme;

    if (message.messageType == MessageType.aiResponse) {
      return isDark ? colorScheme.onPrimaryContainer : colorScheme.primary;
    }

    if (isFromMe) {
      // User's messages - always white text for good contrast on primary color
      return colorScheme.onPrimary;
    } else {
      // Received messages - use theme-appropriate text color
      return colorScheme.onSurface;
    }
  }

  BorderRadius _getBorderRadius(bool isFromMe) {
    const radius = Radius.circular(18);
    const smallRadius = Radius.circular(6);

    if (isFromMe) {
      return const BorderRadius.only(
        topLeft: radius,
        topRight: radius,
        bottomLeft: radius,
        bottomRight: smallRadius,
      );
    } else {
      return const BorderRadius.only(
        topLeft: radius,
        topRight: radius,
        bottomLeft: smallRadius,
        bottomRight: radius,
      );
    }
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${dateTime.day}/${dateTime.month}';
    } else if (difference.inHours > 0) {
      return '${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Now';
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
