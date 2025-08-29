import 'package:attedence_system/presentation/screens/leave_request_screen/leave_request_screen.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/change_password_screen/change_password_screen.dart';
import '../../presentation/screens/edit_profile_screen/edit_profile_screen.dart';
import '../../presentation/screens/home_screen/home_screen.dart';
import '../../presentation/screens/login_screen/login_screen.dart';
import '../../presentation/screens/notifications_screen/notifications_screen.dart';
import '../../presentation/screens/privacy_policy_screen/privacy_policy_screen.dart';
import '../../presentation/screens/profile_screen/profile_screen.dart';
import '../../presentation/screens/settings_screen/settings_screen.dart';



final router = GoRouter(
  // Set the initial location
  initialLocation: AppRoutes.loginScreen,
  routes: [
    GoRoute(
      path: AppRoutes.loginScreen,
      // Uncomment the following line to use the LoginScreen widget
      builder: (context, state) => LoginScreen(),
    ),
    // GoRoute(
    //   path: AppRoutes.registerScreen,
    //   builder: (context, state) => RegisterScreen(),
    // ),
    GoRoute(
      path: AppRoutes.homeScreen,
      builder: (context, state) => HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.profileScreen,
      builder: (context, state) => const ProfileScreen(),
    ),

    GoRoute(
      path: AppRoutes.privacyPolicyScreen,
      builder: (context, state) => const PrivacyPolicyScreen(),
    ),
    GoRoute(
      path: AppRoutes.changePasswordScreen,
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      path: AppRoutes.notificationsScreen,
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: AppRoutes.settingsScreen,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: AppRoutes.editProfileScreen,
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: AppRoutes.leaveRequestScreen,
      builder: (context, state) => const LeaveRequestScreen(),
    ),
  ],
);

abstract class AppRoutes {
  static const loginScreen = '/login';
  static const registerScreen = '/register';
  static const homeScreen = '/home';
  static const profileScreen = '/profile';
  static const settingsScreen = '/settings';
  static const editProfileScreen = '/edit-profile';
  static const changePasswordScreen = '/change-password';
  static const notificationsScreen = '/notifications';
  static const privacyPolicyScreen = '/privacy-policy';
  static const leaveRequestScreen = '/leave-request';
  
}
