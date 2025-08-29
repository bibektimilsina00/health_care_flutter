import 'package:flutter/material.dart';

class PasswordRequirements extends StatelessWidget {
  final String password;

  const PasswordRequirements({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withOpacity(isDark ? .25 : .45),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withOpacity(.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.security, color: scheme.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Password Requirements',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _buildRequirement(
            context,
            'At least 8 characters',
            password.length >= 8,
          ),
          const SizedBox(height: 8),

          _buildRequirement(
            context,
            'Contains uppercase letter',
            RegExp(r'[A-Z]').hasMatch(password),
          ),
          const SizedBox(height: 8),

          _buildRequirement(
            context,
            'Contains lowercase letter',
            RegExp(r'[a-z]').hasMatch(password),
          ),
          const SizedBox(height: 8),

          _buildRequirement(
            context,
            'Contains number',
            RegExp(r'\d').hasMatch(password),
          ),
          const SizedBox(height: 8),

          _buildRequirement(
            context,
            'Contains special character',
            RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password),
          ),
        ],
      ),
    );
  }

  Widget _buildRequirement(BuildContext context, String text, bool isMet) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: isMet ? Colors.green : scheme.outline.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isMet ? Icons.check : Icons.close,
            color: isMet ? Colors.white : scheme.onSurfaceVariant,
            size: 14,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isMet ? Colors.green : scheme.onSurfaceVariant,
              fontWeight: isMet ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
