import 'package:go_router/go_router.dart';
import 'package:health_care/presentation/screens/auth/login_screen.dart';
import 'package:health_care/presentation/screens/auth/register_screen.dart';
import 'package:health_care/presentation/screens/main_screen.dart';
import 'package:health_care/presentation/screens/patient/patient_dashboard.dart';
import 'package:health_care/presentation/screens/doctor/doctor_dashboard.dart';
import 'package:health_care/presentation/screens/chat/chat_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/doctor_profile_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/personal_info_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/professional_info_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/settings_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/notifications_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/privacy_screen.dart';
import 'package:health_care/presentation/screens/doctor/profile/help_support_screen.dart';
import 'package:provider/provider.dart';

import '../../core/notifiers/auth/auth_notifiers.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/';
  static const String patientDashboard = '/patient';
  static const String doctorDashboard = '/doctor';
  static const String chat = '/chat';

  // Doctor Profile Routes
  static const String doctorProfile = '/doctor/profile';
  static const String doctorPersonalInfo = '/doctor/profile/personal-info';
  static const String doctorProfessionalInfo =
      '/doctor/profile/professional-info';
  static const String doctorSettings = '/doctor/profile/settings';
  static const String doctorNotifications = '/doctor/profile/notifications';
  static const String doctorPrivacy = '/doctor/profile/privacy';
  static const String doctorHelpSupport = '/doctor/profile/help-support';
}

final router = GoRouter(
  initialLocation: AppRoutes.main,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
      // redirect: (context, state) {
      //   final authNotifier = Provider.of<AuthNotifier>(context, listen: false);
      //   final bool isLogin = authNotifier.checkAuthStatus();
      //   if (isLogin) {
      //     return AppRoutes.main;
      //   }
      //   return null;
      // },
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: AppRoutes.main,
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: AppRoutes.patientDashboard,
      builder: (context, state) => const PatientDashboard(),
    ),
    GoRoute(
      path: AppRoutes.doctorDashboard,
      builder: (context, state) => const DoctorDashboard(),
    ),
    GoRoute(
      path: '${AppRoutes.chat}/:chatId/:participantName',
      builder: (context, state) => ChatScreen(
        chatId: state.pathParameters['participantId']!,
        chatName: state.pathParameters['participantName']!,
      ),
    ),

    // Doctor Profile Routes
    GoRoute(
      path: AppRoutes.doctorProfile,
      builder: (context, state) => const DoctorProfileScreen(),
    ),
    GoRoute(
      path: AppRoutes.doctorPersonalInfo,
      builder: (context, state) => const PersonalInfoScreen(),
    ),
    GoRoute(
      path: AppRoutes.doctorProfessionalInfo,
      builder: (context, state) => const ProfessionalInfoScreen(),
    ),
    GoRoute(
      path: AppRoutes.doctorSettings,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: AppRoutes.doctorNotifications,
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: AppRoutes.doctorPrivacy,
      builder: (context, state) => const PrivacyScreen(),
    ),
    GoRoute(
      path: AppRoutes.doctorHelpSupport,
      builder: (context, state) => const HelpSupportScreen(),
    ),
  ],
);
