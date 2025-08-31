import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:health_care/app/routes/new_app_routes.dart';
import 'package:provider/provider.dart';
import 'package:health_care/core/notifiers/auth/auth_notifiers.dart';
import 'package:health_care/presentation/screens/patient/patient_dashboard.dart';
import 'package:health_care/presentation/screens/doctor/doctor_dashboard.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthNotifier>(
      builder: (context, authNotifier, child) {
        // Show loading while checking authentication
        if (authNotifier.state.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (!authNotifier.state.isLoggedIn) {
          // Navigate to login if not authenticated
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go(AppRoutes.login);
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Determine which dashboard to show based on user type
        final user = authNotifier.state.user;
        if (user == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushReplacementNamed(context, '/login');
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        switch (user.role.toLowerCase()) {
          case 'patient':
            return const PatientDashboard();
          case 'doctor':
            return const DoctorDashboard();
          default:
            return const PatientDashboard(); // Default to patient dashboard
        }
      },
    );
  }
}
