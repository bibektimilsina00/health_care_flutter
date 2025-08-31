import 'package:flutter/material.dart';

class TypingIndicator extends StatefulWidget {
  final List<String> typingUsers;
  final bool isAITyping;

  const TypingIndicator({
    super.key,
    required this.typingUsers,
    this.isAITyping = false,
  });

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _dotsAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _dotsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<double>(begin: 20.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    if (_shouldShow) {
      _animationController.forward();
      _dotsAnimationController.repeat();
    }
  }

  @override
  void didUpdateWidget(TypingIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    final wasShowing = oldWidget.typingUsers.isNotEmpty || oldWidget.isAITyping;
    final shouldShowNow = _shouldShow;

    if (wasShowing != shouldShowNow) {
      if (shouldShowNow) {
        _animationController.forward();
        _dotsAnimationController.repeat();
      } else {
        _animationController.reverse();
        _dotsAnimationController.stop();
      }
    }
  }

  bool get _shouldShow => widget.typingUsers.isNotEmpty || widget.isAITyping;

  @override
  Widget build(BuildContext context) {
    if (!_shouldShow) {
      return const SizedBox.shrink();
    }

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildUserAvatars(),
                  const SizedBox(width: 12),
                  _buildTypingBubble(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildUserAvatars() {
    if (widget.isAITyping) {
      return Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.purple, Colors.blue]),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(child: Text('🤖', style: TextStyle(fontSize: 16))),
      );
    }

    if (widget.typingUsers.isNotEmpty) {
      return CircleAvatar(
        radius: 16,
        backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
        child: Text(
          widget.typingUsers[0][0].toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
      );
    }

    return const SizedBox(width: 32, height: 32);
  }

  Widget _buildTypingBubble() {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[800]
              : Colors.grey[200],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
            bottomLeft: Radius.circular(4),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTypingText(),
            const SizedBox(height: 4),
            _buildAnimatedDots(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingText() {
    String text;

    if (widget.isAITyping) {
      text = 'AI is typing';
    } else if (widget.typingUsers.length == 1) {
      text = '${widget.typingUsers[0]} is typing';
    } else if (widget.typingUsers.length == 2) {
      text = '${widget.typingUsers[0]} and ${widget.typingUsers[1]} are typing';
    } else if (widget.typingUsers.length > 2) {
      text = '${widget.typingUsers.length} people are typing';
    } else {
      text = 'Typing';
    }

    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey[600],
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildAnimatedDots() {
    return AnimatedBuilder(
      animation: _dotsAnimationController,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final progress = (_dotsAnimationController.value - delay).clamp(
              0.0,
              1.0,
            );
            final scale = (Curves.elasticOut.transform(progress) * 0.5) + 0.5;

            return Transform.scale(
              scale: scale,
              child: Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                decoration: BoxDecoration(
                  color: widget.isAITyping
                      ? Colors.purple.withOpacity(0.7)
                      : Theme.of(context).primaryColor.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _dotsAnimationController.dispose();
    super.dispose();
  }
}
