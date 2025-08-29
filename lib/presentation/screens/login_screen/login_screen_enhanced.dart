import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/notifiers/auth/auth_notifiers.dart';
import '../../../app/services/location_service.dart';
import '../../../core/notifiers/biometric/biometric_notifier.dart';
import '../../../app/routes/app_routes.dart';
import '../../widgets/custom_snack_bar.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'staff@example.com');
  final _passwordCtrl = TextEditingController(text: 'staff123');
  late BiometricNotifier _biometricNotifier;

  @override
  void initState() {
    super.initState();
    _biometricNotifier = context.read<BiometricNotifier>();
    _biometricNotifier.checkBiometricAvailability();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    scheme.surface,
                    scheme.surfaceContainerHighest,
                    scheme.surfaceContainer,
                  ]
                : [
                    const Color(0xfff8fafc),
                    const Color(0xffe2e8f0),
                    const Color(0xfff1f5f9),
                  ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Decorative circles
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      scheme.primary.withOpacity(0.1),
                      scheme.primary.withOpacity(0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -150,
              left: -100,
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      scheme.tertiary.withOpacity(0.08),
                      scheme.tertiary.withOpacity(0.04),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Main content
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // App logo with improved styling
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        color: scheme.surface.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: scheme.shadow.withOpacity(0.1),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                          BoxShadow(
                            color: scheme.primary.withOpacity(0.1),
                            blurRadius: 40,
                            offset: const Offset(0, 5),
                          ),
                        ],
                        border: Border.all(
                          color: scheme.outline.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: Image.asset(
                            'assets/images/app_icon.png',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.business_center_rounded,
                                size: 80,
                                color: scheme.primary,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // App title with improved typography
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [scheme.primary, scheme.tertiary],
                      ).createShader(bounds),
                      child: Text(
                        'AttendEase',
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(
                              fontWeight: FontWeight.w900,
                              fontSize: 32,
                              color: Colors.white,
                              letterSpacing: -0.5,
                            ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Smart Attendance Management',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Welcome back! Sign in to continue',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Enhanced glass card
                    Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 400),
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: scheme.surface.withOpacity(isDark ? 0.7 : 0.85),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: scheme.outline.withOpacity(0.2),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: scheme.shadow.withOpacity(0.08),
                            blurRadius: 32,
                            offset: const Offset(0, 16),
                          ),
                          BoxShadow(
                            color: scheme.shadow.withOpacity(0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Login header
                            Text(
                              'Sign In',
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: scheme.onSurface,
                                  ),
                            ),
                            const SizedBox(height: 32),

                            _enhancedGlassField(
                              label: 'Email Address',
                              controller: _emailCtrl,
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: (v) => v?.contains('@') == true
                                  ? null
                                  : 'Enter a valid email',
                            ),
                            const SizedBox(height: 24),
                            _enhancedGlassField(
                              label: 'Password',
                              controller: _passwordCtrl,
                              icon: Icons.lock_outline,
                              isPassword: true,
                              validator: (v) => (v?.length ?? 0) < 6
                                  ? 'Password must be at least 6 characters'
                                  : null,
                            ),
                            const SizedBox(height: 40),

                            // Enhanced login button
                            Consumer<AuthNotifier>(
                              builder: (_, notifier, __) => Container(
                                width: double.infinity,
                                height: 56,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  gradient: LinearGradient(
                                    colors: notifier.state.isLoading
                                        ? [
                                            scheme.onSurface.withOpacity(0.3),
                                            scheme.onSurface.withOpacity(0.2),
                                          ]
                                        : [scheme.primary, scheme.tertiary],
                                  ),
                                  boxShadow: notifier.state.isLoading
                                      ? []
                                      : [
                                          BoxShadow(
                                            color: scheme.primary.withOpacity(
                                              0.3,
                                            ),
                                            blurRadius: 20,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    foregroundColor: scheme.onPrimary,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  onPressed: notifier.state.isLoading
                                      ? null
                                      : _handleLogin,
                                  child: notifier.state.isLoading
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: scheme.onSurface
                                                    .withOpacity(0.7),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Text(
                                              'Signing In...',
                                              style: TextStyle(
                                                color: scheme.onSurface
                                                    .withOpacity(0.7),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.login_rounded,
                                              size: 20,
                                              color: scheme.onPrimary,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              'Sign In',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                color: scheme.onPrimary,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            ),

                            // Enhanced biometric button
                            Consumer<BiometricNotifier>(
                              builder: (context, biometricNotifier, child) {
                                if (biometricNotifier.isBiometricAvailable &&
                                    biometricNotifier.isBiometricSetup) {
                                  return Column(
                                    children: [
                                      const SizedBox(height: 16),

                                      // Divider with text
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Divider(
                                              color: scheme.outline.withOpacity(
                                                0.3,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                            ),
                                            child: Text(
                                              'or',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color:
                                                        scheme.onSurfaceVariant,
                                                  ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Divider(
                                              color: scheme.outline.withOpacity(
                                                0.3,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 16),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 56,
                                        child: OutlinedButton.icon(
                                          onPressed: () async {
                                            await biometricNotifier
                                                .authenticateWithBiometric();
                                            if (context
                                                .read<AuthNotifier>()
                                                .state
                                                .isLoggedIn) {
                                              if (!mounted) return;
                                              context.go(AppRoutes.homeScreen);
                                            }
                                          },
                                          icon: Icon(
                                            Icons.fingerprint_rounded,
                                            size: 24,
                                            color: scheme.primary,
                                          ),
                                          label: Text(
                                            'Use Biometric Authentication',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: scheme.primary,
                                            ),
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: scheme.primary,
                                            side: BorderSide(
                                              color: scheme.primary.withOpacity(
                                                0.5,
                                              ),
                                              width: 1.5,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            backgroundColor: scheme.primary
                                                .withOpacity(0.05),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                } else {
                                  return const SizedBox.shrink();
                                }
                              },
                            ),

                            const SizedBox(height: 24),

                            // Enhanced sign up link
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                              ),
                              child: RichText(
                                text: TextSpan(
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                  children: [
                                    const TextSpan(
                                      text: "Don't have an account? ",
                                    ),
                                    TextSpan(
                                      text: "Sign up",
                                      style: TextStyle(
                                        color: scheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Footer with version info
                    Text(
                      'Secure • Reliable • Fast',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant.withOpacity(0.6),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _enhancedGlassField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool isPassword = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outline.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        style: TextStyle(color: scheme.onSurface, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(
            icon,
            color: scheme.primary.withOpacity(0.7),
            size: 22,
          ),
          filled: true,
          fillColor: scheme.surface.withOpacity(0.8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: scheme.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: scheme.error, width: 1),
          ),
          labelStyle: TextStyle(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
        ),
        validator: validator,
      ),
    );
  }

  void _handleLogin() async {
    if (_formKey.currentState?.validate() ?? false) {
      final notifier = context.read<AuthNotifier>();
      final locationService = GetIt.instance<LocationService>();
      final locationData = await locationService.getLocation();

      if (locationData == null) {
        if (!mounted) return;
        showErrorSnackBar(
          context: context,
          message: 'Location not available. Please enable location services.',
        );
        return;
      }

      await notifier.login(_emailCtrl.text.trim(), _passwordCtrl.text.trim());
      if (!mounted) return;
      if (notifier.state.isFailure) {
        showErrorSnackBar(context: context, message: notifier.state.error);
      } else if (notifier.state.isLoggedIn) {
        context.go(AppRoutes.homeScreen);
      }
    }
  }
}
