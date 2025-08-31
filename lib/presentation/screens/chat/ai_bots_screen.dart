import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:health_care/core/model/chat/chat_model.dart';
import 'package:health_care/presentation/screens/chat/chat_screen.dart';

import '../../../core/notifiers/chat/chat_notifier.dart';

class AIBotsScreen extends StatefulWidget {
  const AIBotsScreen({super.key});

  @override
  State<AIBotsScreen> createState() => _AIBotsScreenState();
}

class _AIBotsScreenState extends State<AIBotsScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Health Assistant',
    'Mental Health',
    'Nutrition',
    'Fitness',
    'Emergency',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatNotifier>().loadAIBots();
      _animationController.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF1A1A2E)
          : const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('AI Assistants'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _showBotInfo,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            _buildCategoryFilter(),
            Expanded(
              child: Consumer<ChatNotifier>(
                builder: (context, chatNotifier, child) {
                  final state = chatNotifier.state;

                  if (state.isLoading) {
                    return _buildLoadingState();
                  }

                  if (state.hasError) {
                    return _buildErrorState(state.error, chatNotifier);
                  }

                  final filteredBots = _filterBots(state.aiBots);

                  if (filteredBots.isEmpty) {
                    return _buildEmptyState();
                  }

                  return _buildBotsGrid(filteredBots);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.grey[300]!,
                ),
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : Theme.of(context).textTheme.bodyLarge?.color,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBotsGrid(List<AIBotModel> bots) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: bots.length,
      itemBuilder: (context, index) {
        final bot = bots[index];
        return _buildBotCard(bot);
      },
    );
  }

  Widget _buildBotCard(AIBotModel bot) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => _openBotChat(bot),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[800] : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: _getBotGradient(bot.specialty),
                ),
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: _getBotGradient(bot.specialty)[0].withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(bot.avatar, style: const TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              bot.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: _getBotGradient(bot.specialty)[0].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                bot.specialty,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _getBotGradient(bot.specialty)[0],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              bot.description,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _getBotGradient(bot.specialty),
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Start Chat',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Loading AI Assistants...',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error, ChatNotifier chatNotifier) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: const TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => chatNotifier.loadAIBots(),
            child: const Text('Try Again'),
          ),
        ],
      ),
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
              Icons.smart_toy,
              size: 60,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'No AI assistants found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Try selecting a different category',
            style: TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  List<AIBotModel> _filterBots(List<AIBotModel> bots) {
    if (_selectedCategory == 'All') {
      return bots;
    }
    return bots.where((bot) => bot.specialty == _selectedCategory).toList();
  }

  List<Color> _getBotGradient(String specialty) {
    switch (specialty) {
      case 'Health Assistant':
        return [Colors.blue, Colors.blue.shade300];
      case 'Mental Health':
        return [Colors.purple, Colors.purple.shade300];
      case 'Nutrition':
        return [Colors.green, Colors.green.shade300];
      case 'Fitness':
        return [Colors.orange, Colors.orange.shade300];
      case 'Emergency':
        return [Colors.red, Colors.red.shade300];
      default:
        return [Colors.teal, Colors.teal.shade300];
    }
  }

  void _openBotChat(AIBotModel bot) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(
          chatId: 'ai-${bot.id}',
          chatName: bot.name,
          chatAvatar: bot.avatar,
          chatType: ChatType.aiBot,
        ),
      ),
    );
  }

  void _showBotInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('AI Assistants'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Our AI assistants are designed to help you with various health-related questions and concerns.',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 16),
            Text('Features:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('• 24/7 availability'),
            Text('• Instant responses'),
            Text('• Health information & tips'),
            Text('• Symptom assessment'),
            Text('• Mental health support'),
            Text('• Nutrition guidance'),
            SizedBox(height: 16),
            Text(
              'Note: AI assistants provide information only and should not replace professional medical advice.',
              style: TextStyle(
                fontSize: 12,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
