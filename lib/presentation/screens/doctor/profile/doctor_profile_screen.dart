import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/notifiers/auth/auth_notifiers.dart';
import '../../../../app/routes/app_routes.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen>
    with TickerProviderStateMixin {
  // Animation Controllers
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;

  bool _isOnline = true;

  // Mock Data - Replace with actual user data
  final Map<String, dynamic> _doctorProfile = {
    'fullName': 'Dr. Sarah Johnson',
    'email': 'sarah.johnson@healthcareapp.com',
    'phone': '+1 (555) 123-4567',
    'specialization': 'Cardiologist',
    'experience': '12 Years',
    'location': 'New York, NY',
    'rating': 4.8,
    'totalPatients': 1247,
    'consultationFee': 150,
    'medicalLicense': 'MD12345NY',
  };

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
  }

  void _startAnimations() {
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _logout() async {
    HapticFeedback.heavyImpact();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.logout_rounded, color: Colors.red, size: 24),
            SizedBox(width: 12),
            Text('Logout'),
          ],
        ),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel', style: TextStyle(color: Colors.grey[600])),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await context.read<AuthNotifier>().logout();
        if (mounted) {
          context.go(AppRoutes.login);
        }
      } catch (e) {
        _showErrorSnackBar('Logout failed. Please try again.');
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(),
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) => FadeTransition(
            opacity: _fadeAnimation,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildSliverAppBar(theme, isDarkMode),
                SliverToBoxAdapter(
                  child: Transform.translate(
                    offset: Offset(0, _slideAnimation.value),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          _buildQuickStats(theme, isDarkMode),
                          const SizedBox(height: 30),
                          _buildMenuList(theme, isDarkMode),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(ThemeData theme, bool isDarkMode) {
    return SliverAppBar(
      expandedHeight: 280,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: Colors.transparent,

      flexibleSpace: FlexibleSpaceBar(
        background: Transform.scale(
          scale: _scaleAnimation.value,
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 60),

                // Profile Picture with Online Status
                Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            isDarkMode
                                ? Colors.white.withOpacity(0.15)
                                : theme.colorScheme.primary.withOpacity(0.15),
                            isDarkMode
                                ? Colors.white.withOpacity(0.05)
                                : theme.colorScheme.primary.withOpacity(0.05),
                          ],
                        ),
                        border: Border.all(
                          color: isDarkMode
                              ? Colors.white.withOpacity(0.7)
                              : theme.colorScheme.primary.withOpacity(0.7),
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isDarkMode
                                ? Colors.black.withOpacity(0.3)
                                : theme.colorScheme.primary.withOpacity(0.15),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 47,
                        backgroundColor: Colors.transparent,
                        child: Icon(
                          Icons.person_rounded,
                          size: 50,
                          color: isDarkMode
                              ? Colors.white
                              : theme.colorScheme.primary,
                        ),
                      ),
                    ),

                    // Online Status
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: _isOnline
                              ? Colors.green
                              : (isDarkMode
                                    ? Colors.grey[700]
                                    : Colors.grey[400]),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDarkMode
                                ? Colors.white.withOpacity(0.7)
                                : theme.colorScheme.primary.withOpacity(0.7),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  (_isOnline
                                          ? Colors.green
                                          : (isDarkMode
                                                ? Colors.grey[700]!
                                                : Colors.grey[400]!))
                                      .withOpacity(0.4),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Icon(
                          _isOnline ? Icons.circle : Icons.circle_outlined,
                          color: Colors.white,
                          size: 10,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Doctor Name
                Text(
                  _doctorProfile['fullName'],
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 6),

                // Specialization
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? Colors.white.withOpacity(0.15)
                        : theme.colorScheme.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _doctorProfile['specialization'],
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(5, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 1),
                        child: Icon(
                          index < _doctorProfile['rating'].floor()
                              ? Icons.star_rounded
                              : Icons.star_border_rounded,
                          color: Colors.amber,
                          size: 18,
                        ),
                      );
                    }),
                    const SizedBox(width: 8),
                    Text(
                      '${_doctorProfile['rating']} • ${_doctorProfile['totalPatients']} patients',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStats(ThemeData theme, bool isDarkMode) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            theme,
            isDarkMode,
            'Patients',
            _doctorProfile['totalPatients'].toString(),
            Icons.people_rounded,
            Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            theme,
            isDarkMode,
            'Experience',
            _doctorProfile['experience'],
            Icons.work_rounded,
            Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            theme,
            isDarkMode,
            'Rating',
            '${_doctorProfile['rating']}/5',
            Icons.star_rounded,
            Colors.amber,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    ThemeData theme,
    bool isDarkMode,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.white.withValues(alpha: 0.1)
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode
              ? Colors.white.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDarkMode
                  ? Colors.white.withValues(alpha: 0.7)
                  : theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuList(ThemeData theme, bool isDarkMode) {
    final menuItems = [
      {
        'title': 'Personal Information',
        'subtitle': 'Manage your personal details',
        'icon': Icons.person_rounded,
        'color': theme.primaryColor,
        'page': '/doctor/profile/personal-info',
      },
      {
        'title': 'Professional Information',
        'subtitle': 'Update your medical credentials',
        'icon': Icons.medical_services_rounded,
        'color': Colors.blue,
        'page': '/doctor/profile/professional-info',
      },
      {
        'title': 'Appointment Settings',
        'subtitle': 'Configure consultation preferences',
        'icon': Icons.calendar_today_rounded,
        'color': Colors.orange,
        'page': '/doctor/profile/appointments',
      },
      {
        'title': 'Notifications',
        'subtitle': 'Customize your notifications',
        'icon': Icons.notifications_rounded,
        'color': Colors.purple,
        'page': '/doctor/profile/notifications',
      },
      {
        'title': 'Privacy & Security',
        'subtitle': 'Manage privacy settings',
        'icon': Icons.security_rounded,
        'color': Colors.red,
        'page': '/doctor/profile/privacy',
      },
      {
        'title': 'Payment & Billing',
        'subtitle': 'Manage payment methods',
        'icon': Icons.payment_rounded,
        'color': Colors.green,
        'page': '/doctor/profile/billing',
      },
      {
        'title': 'Analytics & Reports',
        'subtitle': 'View your performance metrics',
        'icon': Icons.analytics_rounded,
        'color': Colors.indigo,
        'page': '/doctor/profile/analytics',
      },
      {
        'title': 'Help & Support',
        'subtitle': 'Get assistance and contact support',
        'icon': Icons.help_center_rounded,
        'color': Colors.cyan,
        'page': '/doctor/profile/help',
      },
      {
        'title': 'App Settings',
        'subtitle': 'Configure app preferences',
        'icon': Icons.settings_rounded,
        'color': Colors.grey,
        'page': '/doctor/profile/settings',
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDarkMode
              ? Colors.white.withValues(alpha: 0.1)
              : Colors.white.withValues(alpha: 0.3),
        ),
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
          // Online Status Toggle
          _buildOnlineStatusTile(theme, isDarkMode),

          // Menu Items
          ...menuItems.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;

            return Column(
              children: [
                if (index > 0) _buildDivider(isDarkMode),
                _buildMenuTile(
                  theme,
                  isDarkMode,
                  item['title'] as String,
                  item['subtitle'] as String,
                  item['icon'] as IconData,
                  item['color'] as Color,
                  () => _navigateToPage(item['page'] as String),
                ),
              ],
            );
          }),

          _buildDivider(isDarkMode),

          // Logout
          _buildMenuTile(
            theme,
            isDarkMode,
            'Logout',
            'Sign out of your account',
            Icons.logout_rounded,
            Colors.red,
            _logout,
          ),
        ],
      ),
    );
  }

  Widget _buildOnlineStatusTile(ThemeData theme, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (_isOnline ? Colors.green : Colors.grey).withValues(
                alpha: 0.1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.circle,
              color: _isOnline ? Colors.green : Colors.grey,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Online Status',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDarkMode
                        ? Colors.white
                        : theme.colorScheme.onSurface,
                  ),
                ),
                Text(
                  _isOnline
                      ? 'Available for consultations'
                      : 'Currently offline',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDarkMode
                        ? Colors.white.withValues(alpha: 0.7)
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _isOnline,
            onChanged: (value) {
              HapticFeedback.lightImpact();
              setState(() {
                _isOnline = value;
              });
            },
            activeColor: Colors.green,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(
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
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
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
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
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
      indent: 16,
      endIndent: 16,
    );
  }

  void _navigateToPage(String route) {
    switch (route) {
      case '/doctor/profile/personal-info':
        context.push(AppRoutes.doctorPersonalInfo);
        break;
      case '/doctor/profile/professional-info':
        context.push(AppRoutes.doctorProfessionalInfo);
        break;
      case '/doctor/profile/appointments':
        _showComingSoon('Appointment Settings');
        break;
      case '/doctor/profile/notifications':
        context.push(AppRoutes.doctorNotifications);
        break;
      case '/doctor/profile/privacy':
        context.push(AppRoutes.doctorPrivacy);
        break;
      case '/doctor/profile/billing':
        _showComingSoon('Payment & Billing');
        break;
      case '/doctor/profile/analytics':
        _showComingSoon('Analytics & Reports');
        break;
      case '/doctor/profile/help':
        context.push(AppRoutes.doctorHelpSupport);
        break;
      case '/doctor/profile/settings':
        context.push(AppRoutes.doctorSettings);
        break;
      default:
        _showComingSoon('Feature');
        break;
    }
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}
