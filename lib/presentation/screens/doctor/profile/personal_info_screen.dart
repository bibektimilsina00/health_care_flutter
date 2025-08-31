import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isEditing = false;
  bool _isLoading = false;

  // Text Controllers
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _locationController;
  late TextEditingController _dobController;
  late TextEditingController _genderController;
  late TextEditingController _emergencyContactController;

  // Mock Data
  final Map<String, String> _personalInfo = {
    'fullName': 'Dr. Sarah Johnson',
    'email': 'sarah.johnson@healthcareapp.com',
    'phone': '+1 (555) 123-4567',
    'location': 'New York, NY',
    'dateOfBirth': '15/03/1985',
    'gender': 'Female',
    'emergencyContact': '+1 (555) 987-6543',
  };

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeControllers();
    _animationController.forward();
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

  void _initializeControllers() {
    _fullNameController = TextEditingController(
      text: _personalInfo['fullName'],
    );
    _emailController = TextEditingController(text: _personalInfo['email']);
    _phoneController = TextEditingController(text: _personalInfo['phone']);
    _locationController = TextEditingController(
      text: _personalInfo['location'],
    );
    _dobController = TextEditingController(text: _personalInfo['dateOfBirth']);
    _genderController = TextEditingController(text: _personalInfo['gender']);
    _emergencyContactController = TextEditingController(
      text: _personalInfo['emergencyContact'],
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    _emergencyContactController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      setState(() {
        _isEditing = false;
        _personalInfo['fullName'] = _fullNameController.text;
        _personalInfo['phone'] = _phoneController.text;
        _personalInfo['location'] = _locationController.text;
        _personalInfo['dateOfBirth'] = _dobController.text;
        _personalInfo['gender'] = _genderController.text;
        _personalInfo['emergencyContact'] = _emergencyContactController.text;
      });

      _showSuccessSnackBar();
    } catch (e) {
      _showErrorSnackBar();
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSuccessSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Personal information updated successfully!'),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showErrorSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.error, color: Colors.white),
            SizedBox(width: 12),
            Text('Failed to update information. Please try again.'),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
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
          'Personal Information',
          style: TextStyle(
            color: theme.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (_isEditing)
            TextButton(
              onPressed: () => setState(() => _isEditing = false),
              child: const Text('Cancel'),
            ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) => FadeTransition(
          opacity: _fadeAnimation,
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildInfoCard(theme, isDarkMode),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: _isLoading
          ? Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: theme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            )
          : FloatingActionButton.extended(
              onPressed: _isEditing
                  ? _saveChanges
                  : () => setState(() => _isEditing = true),
              backgroundColor: theme.primaryColor,
              label: Text(
                _isEditing ? 'Save Changes' : 'Edit Information',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              icon: Icon(
                _isEditing ? Icons.save_rounded : Icons.edit_rounded,
                color: Colors.white,
              ),
            ),
    );
  }

  Widget _buildInfoCard(ThemeData theme, bool isDarkMode) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextField(
            theme,
            isDarkMode,
            'Full Name',
            _fullNameController,
            Icons.person_outline_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Email Address',
            _emailController,
            Icons.email_rounded,
            enabled: false,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Phone Number',
            _phoneController,
            Icons.phone_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Location',
            _locationController,
            Icons.location_on_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Date of Birth',
            _dobController,
            Icons.cake_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Gender',
            _genderController,
            Icons.person_2_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Emergency Contact',
            _emergencyContactController,
            Icons.emergency_rounded,
            enabled: _isEditing,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    ThemeData theme,
    bool isDarkMode,
    String label,
    TextEditingController controller,
    IconData icon, {
    bool enabled = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: isDarkMode
                ? Colors.white.withValues(alpha: 0.8)
                : theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          enabled: enabled,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: enabled
                ? (isDarkMode ? Colors.white : theme.colorScheme.onSurface)
                : (isDarkMode
                      ? Colors.white.withValues(alpha: 0.5)
                      : theme.colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.7,
                        )),
          ),
          decoration: InputDecoration(
            prefixIcon: Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: enabled
                    ? theme.primaryColor.withValues(alpha: 0.1)
                    : Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: enabled ? theme.primaryColor : Colors.grey,
                size: 18,
              ),
            ),
            filled: true,
            fillColor: enabled
                ? (isDarkMode
                      ? Colors.white.withValues(alpha: 0.1)
                      : theme.colorScheme.surfaceContainerHighest)
                : (isDarkMode
                      ? Colors.white.withValues(alpha: 0.05)
                      : theme.colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.3,
                        )),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: isDarkMode
                    ? Colors.white.withValues(alpha: 0.3)
                    : theme.colorScheme.outline.withValues(alpha: 0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: theme.primaryColor, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
          validator: enabled
              ? (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }
}
