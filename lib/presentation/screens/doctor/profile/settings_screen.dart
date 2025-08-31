import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  // Settings State
  bool _darkMode = false;
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _locationServices = true;
  bool _autoBackup = true;
  String _language = 'English';
  final String _theme = 'System';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _animationController.forward();
    _loadSettings();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
  }

  void _loadSettings() {
    // Load settings from storage
    final brightness = Theme.of(context).brightness;
    setState(() {
      _darkMode = brightness == Brightness.dark;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('English'),
            _buildLanguageOption('Spanish'),
            _buildLanguageOption('French'),
            _buildLanguageOption('German'),
            _buildLanguageOption('Chinese'),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String language) {
    return RadioListTile<String>(
      title: Text(language),
      value: language,
      groupValue: _language,
      onChanged: (value) {
        setState(() => _language = value!);
        Navigator.of(context).pop();
      },
      activeColor: Theme.of(context).primaryColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF1a1a2e)
          : const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_rounded, color: theme.primaryColor),
        ),
        title: Text(
          'App Settings',
          style: TextStyle(
            color: theme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) => FadeTransition(
          opacity: _fadeAnimation,
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildAppearanceSection(theme, isDarkMode),
                  const SizedBox(height: 20),
                  _buildNotificationSection(theme, isDarkMode),
                  const SizedBox(height: 20),
                  _buildGeneralSection(theme, isDarkMode),
                  const SizedBox(height: 20),
                  _buildDataSection(theme, isDarkMode),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppearanceSection(ThemeData theme, bool isDarkMode) {
    return _buildSettingsCard(
      theme,
      isDarkMode,
      'Appearance',
      Icons.palette_rounded,
      Colors.purple,
      [
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Dark Mode',
          'Use dark theme',
          Icons.dark_mode_rounded,
          _darkMode,
          (value) => setState(() => _darkMode = value),
        ),
        _buildDivider(isDarkMode),
        _buildTapTile(
          theme,
          isDarkMode,
          'Language',
          _language,
          Icons.language_rounded,
          Colors.blue,
          _showLanguageDialog,
        ),
        _buildDivider(isDarkMode),
        _buildTapTile(
          theme,
          isDarkMode,
          'Theme',
          _theme,
          Icons.color_lens_rounded,
          Colors.green,
          () {},
        ),
      ],
    );
  }

  Widget _buildNotificationSection(ThemeData theme, bool isDarkMode) {
    return _buildSettingsCard(
      theme,
      isDarkMode,
      'Notifications',
      Icons.notifications_rounded,
      Colors.orange,
      [
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Push Notifications',
          'Receive push notifications',
          Icons.notifications_active_rounded,
          _pushNotifications,
          (value) => setState(() => _pushNotifications = value),
        ),
        _buildDivider(isDarkMode),
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Email Notifications',
          'Receive email updates',
          Icons.email_rounded,
          _emailNotifications,
          (value) => setState(() => _emailNotifications = value),
        ),
        _buildDivider(isDarkMode),
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Sound',
          'Notification sounds',
          Icons.volume_up_rounded,
          _soundEnabled,
          (value) => setState(() => _soundEnabled = value),
        ),
        _buildDivider(isDarkMode),
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Vibration',
          'Haptic feedback',
          Icons.vibration_rounded,
          _vibrationEnabled,
          (value) => setState(() => _vibrationEnabled = value),
        ),
      ],
    );
  }

  Widget _buildGeneralSection(ThemeData theme, bool isDarkMode) {
    return _buildSettingsCard(
      theme,
      isDarkMode,
      'General',
      Icons.settings_rounded,
      Colors.grey,
      [
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Location Services',
          'Allow location access',
          Icons.location_on_rounded,
          _locationServices,
          (value) => setState(() => _locationServices = value),
        ),
        _buildDivider(isDarkMode),
        _buildTapTile(
          theme,
          isDarkMode,
          'Clear Cache',
          'Free up storage space',
          Icons.storage_rounded,
          Colors.red,
          _clearCache,
        ),
        _buildDivider(isDarkMode),
        _buildTapTile(
          theme,
          isDarkMode,
          'Reset Settings',
          'Restore default settings',
          Icons.restore_rounded,
          Colors.orange,
          _resetSettings,
        ),
      ],
    );
  }

  Widget _buildDataSection(ThemeData theme, bool isDarkMode) {
    return _buildSettingsCard(
      theme,
      isDarkMode,
      'Data & Storage',
      Icons.cloud_rounded,
      Colors.indigo,
      [
        _buildSwitchTile(
          theme,
          isDarkMode,
          'Auto Backup',
          'Automatically backup data',
          Icons.backup_rounded,
          _autoBackup,
          (value) => setState(() => _autoBackup = value),
        ),
        _buildDivider(isDarkMode),
        _buildTapTile(
          theme,
          isDarkMode,
          'Export Data',
          'Download your data',
          Icons.download_rounded,
          Colors.green,
          _exportData,
        ),
        _buildDivider(isDarkMode),
        _buildTapTile(
          theme,
          isDarkMode,
          'Data Usage',
          '2.3 GB used this month',
          Icons.data_usage_rounded,
          Colors.blue,
          () {},
        ),
      ],
    );
  }

  Widget _buildSettingsCard(
    ThemeData theme,
    bool isDarkMode,
    String title,
    IconData icon,
    Color iconColor,
    List<Widget> children,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.white.withValues(alpha: 0.1) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : iconColor,
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile(
    ThemeData theme,
    bool isDarkMode,
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: theme.primaryColor, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDarkMode
                        ? Colors.white
                        : theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDarkMode
                        ? Colors.white.withValues(alpha: 0.7)
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: (val) {
              HapticFeedback.lightImpact();
              onChanged(val);
            },
            activeColor: theme.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildTapTile(
    ThemeData theme,
    bool isDarkMode,
    String title,
    String subtitle,
    IconData icon,
    Color iconColor,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDarkMode
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDarkMode
                            ? Colors.white.withValues(alpha: 0.7)
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDarkMode
                    ? Colors.white.withValues(alpha: 0.5)
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider(bool isDarkMode) {
    return Divider(
      height: 1,
      thickness: 1,
      color: isDarkMode
          ? Colors.white.withValues(alpha: 0.1)
          : Colors.grey.withValues(alpha: 0.2),
      indent: 56,
      endIndent: 20,
    );
  }

  void _clearCache() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Clear Cache'),
        content: const Text(
          'This will clear temporary files and free up storage space. Continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cache cleared successfully!')),
              );
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _resetSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Reset Settings'),
        content: const Text(
          'This will restore all settings to their default values. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset to default!')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _exportData() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Preparing data export...'),
        action: SnackBarAction(label: 'Download', onPressed: () {}),
      ),
    );
  }
}
