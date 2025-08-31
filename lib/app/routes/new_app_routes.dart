import 'package:go_router/go_router.dart';
import 'package:health_care/presentation/screens/auth/login_screen.dart';
import 'package:health_care/presentation/screens/auth/register_screen.dart';
import 'package:health_care/presentation/screens/main_screen.dart';
import 'package:health_care/presentation/screens/patient/patient_dashboard.dart';
import 'package:health_care/presentation/screens/doctor/doctor_dashboard.dart';
import 'package:health_care/presentation/screens/chat/chat_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/';
  static const String patientDashboard = '/patient';
  static const String doctorDashboard = '/doctor';
  static const String chat = '/chat';
}

final router = GoRouter(
  initialLocation: AppRoutes.main,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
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
  ],
);
