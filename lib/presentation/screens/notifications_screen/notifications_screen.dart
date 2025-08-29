import 'package:flutter/material.dart';

import 'widgets/notification_category.dart';
import 'widgets/notification_switch_tile.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Notification settings state
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _attendanceReminders = true;
  bool _leaveUpdates = true;
  bool _scheduleChanges = true;
  bool _systemAnnouncements = false;
  bool _marketingEmails = false;
  bool _securityAlerts = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [scheme.surface, scheme.surfaceContainerHighest]
                : [const Color(0xfff5f7fa), const Color(0xffe4e7f1)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            NotificationCategory(
              title: 'General',
              icon: Icons.notifications,
              children: [
                NotificationSwitchTile(
                  title: 'Push Notifications',
                  subtitle: 'Receive notifications on your device',
                  value: _pushNotifications,
                  onChanged: (value) =>
                      setState(() => _pushNotifications = value),
                ),
                NotificationSwitchTile(
                  title: 'Email Notifications',
                  subtitle: 'Receive notifications via email',
                  value: _emailNotifications,
                  onChanged: (value) =>
                      setState(() => _emailNotifications = value),
                ),
              ],
            ),
            const SizedBox(height: 24),

            NotificationCategory(
              title: 'Attendance',
              icon: Icons.access_time,
              children: [
                NotificationSwitchTile(
                  title: 'Attendance Reminders',
                  subtitle: 'Get reminded to check in/out',
                  value: _attendanceReminders,
                  onChanged: (value) =>
                      setState(() => _attendanceReminders = value),
                ),
                NotificationSwitchTile(
                  title: 'Leave Updates',
                  subtitle: 'Updates on leave requests and approvals',
                  value: _leaveUpdates,
                  onChanged: (value) => setState(() => _leaveUpdates = value),
                ),
                NotificationSwitchTile(
                  title: 'Schedule Changes',
                  subtitle: 'Notifications about schedule modifications',
                  value: _scheduleChanges,
                  onChanged: (value) =>
                      setState(() => _scheduleChanges = value),
                ),
              ],
            ),
            const SizedBox(height: 24),

            NotificationCategory(
              title: 'System',
              icon: Icons.settings,
              children: [
                NotificationSwitchTile(
                  title: 'System Announcements',
                  subtitle: 'Important updates from the company',
                  value: _systemAnnouncements,
                  onChanged: (value) =>
                      setState(() => _systemAnnouncements = value),
                ),
                NotificationSwitchTile(
                  title: 'Security Alerts',
                  subtitle: 'Security-related notifications',
                  value: _securityAlerts,
                  onChanged: (value) => setState(() => _securityAlerts = value),
                ),
              ],
            ),
            const SizedBox(height: 24),

            NotificationCategory(
              title: 'Marketing',
              icon: Icons.campaign,
              children: [
                NotificationSwitchTile(
                  title: 'Marketing Emails',
                  subtitle: 'Promotional content and updates',
                  value: _marketingEmails,
                  onChanged: (value) =>
                      setState(() => _marketingEmails = value),
                ),
              ],
            ),
            const SizedBox(height: 32),

            _buildSaveButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withOpacity(.35)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: scheme.primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Changes are saved automatically',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // TODO: Save notification preferences
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        const Text('Notification preferences saved!'),
                      ],
                    ),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                'Save Preferences',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
