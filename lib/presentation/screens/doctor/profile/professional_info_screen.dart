import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfessionalInfoScreen extends StatefulWidget {
  const ProfessionalInfoScreen({super.key});

  @override
  State<ProfessionalInfoScreen> createState() => _ProfessionalInfoScreenState();
}

class _ProfessionalInfoScreenState extends State<ProfessionalInfoScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isEditing = false;
  bool _isLoading = false;

  // Text Controllers
  late TextEditingController _specializationController;
  late TextEditingController _medicalLicenseController;
  late TextEditingController _experienceController;
  late TextEditingController _educationController;
  late TextEditingController _consultationFeeController;
  late TextEditingController _bioController;
  late TextEditingController _hospitalController;
  late TextEditingController _languagesController;

  // Mock Data
  final Map<String, String> _professionalInfo = {
    'specialization': 'Cardiologist',
    'medicalLicense': 'MD12345NY',
    'experience': '12 Years',
    'education': 'MD from Harvard Medical School',
    'consultationFee': '150',
    'bio':
        'Experienced cardiologist specializing in preventive cardiology and heart disease management.',
    'hospital': 'New York Presbyterian Hospital',
    'languages': 'English, Spanish, French',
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
    _specializationController = TextEditingController(
      text: _professionalInfo['specialization'],
    );
    _medicalLicenseController = TextEditingController(
      text: _professionalInfo['medicalLicense'],
    );
    _experienceController = TextEditingController(
      text: _professionalInfo['experience'],
    );
    _educationController = TextEditingController(
      text: _professionalInfo['education'],
    );
    _consultationFeeController = TextEditingController(
      text: _professionalInfo['consultationFee'],
    );
    _bioController = TextEditingController(text: _professionalInfo['bio']);
    _hospitalController = TextEditingController(
      text: _professionalInfo['hospital'],
    );
    _languagesController = TextEditingController(
      text: _professionalInfo['languages'],
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _specializationController.dispose();
    _medicalLicenseController.dispose();
    _experienceController.dispose();
    _educationController.dispose();
    _consultationFeeController.dispose();
    _bioController.dispose();
    _hospitalController.dispose();
    _languagesController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);

    try {
      await Future.delayed(const Duration(seconds: 1));

      setState(() {
        _isEditing = false;
        _professionalInfo['specialization'] = _specializationController.text;
        _professionalInfo['experience'] = _experienceController.text;
        _professionalInfo['education'] = _educationController.text;
        _professionalInfo['consultationFee'] = _consultationFeeController.text;
        _professionalInfo['bio'] = _bioController.text;
        _professionalInfo['hospital'] = _hospitalController.text;
        _professionalInfo['languages'] = _languagesController.text;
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
            Text('Professional information updated successfully!'),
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
          'Professional Information',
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
            'Specialization',
            _specializationController,
            Icons.medical_services_outlined,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Medical License',
            _medicalLicenseController,
            Icons.card_membership_rounded,
            enabled: false,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  theme,
                  isDarkMode,
                  'Experience',
                  _experienceController,
                  Icons.work_outline_rounded,
                  enabled: _isEditing,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  theme,
                  isDarkMode,
                  'Consultation Fee (\$)',
                  _consultationFeeController,
                  Icons.attach_money_rounded,
                  enabled: _isEditing,
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Education',
            _educationController,
            Icons.school_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Hospital/Clinic',
            _hospitalController,
            Icons.local_hospital_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Languages',
            _languagesController,
            Icons.language_rounded,
            enabled: _isEditing,
          ),
          const SizedBox(height: 20),
          _buildTextField(
            theme,
            isDarkMode,
            'Bio',
            _bioController,
            Icons.description_rounded,
            enabled: _isEditing,
            maxLines: 4,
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
    int maxLines = 1,
    TextInputType? keyboardType,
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
          maxLines: maxLines,
          keyboardType: keyboardType,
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
                    ? Colors.blue.withValues(alpha: 0.1)
                    : Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: enabled ? Colors.blue : Colors.grey,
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
              borderSide: BorderSide(color: Colors.blue, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: maxLines > 1 ? 16 : 16,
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
