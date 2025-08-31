import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:get_it/get_it.dart';
import 'package:health_care/core/notifiers/patient/patient_notifier.dart';
import 'package:health_care/core/notifiers/ai/ai_notifier.dart';
import 'package:health_care/core/notifiers/chat/chat_notifier.dart';
import 'package:health_care/presentation/screens/patient/home/patient_home_screen.dart';
import 'package:health_care/presentation/screens/patient/doctors/doctors_screen.dart';
import 'package:health_care/presentation/screens/patient/health/health_screen.dart';
import 'package:health_care/presentation/screens/patient/profile/patient_profile_screen.dart';
import 'package:health_care/presentation/screens/notifications_screen/notifications_screen.dart';
import 'package:health_care/presentation/screens/chat/chat_list_screen.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  late PersistentTabController _controller;

  final List<Widget> _screens = [
    const PatientHomeScreen(),
    const DoctorsScreen(),
    ChangeNotifierProvider<ChatNotifier>(
      create: (context) => GetIt.instance<ChatNotifier>(),
      child: const ChatListScreen(),
    ),
    const NotificationsScreen(),
    const PatientProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);

    // Load initial data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PatientNotifier>().loadPatientData();
      context.read<AiNotifier>().loadHealthPredictions();
    });
  }

  List<PersistentBottomNavBarItem> _navBarItems() {
    final theme = Theme.of(context);

    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home_rounded),
        title: "Home",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
        routeAndNavigatorSettings: RouteAndNavigatorSettings(
          initialRoute: "/",
          routes: {"/first": (final context) => const PatientHomeScreen()},
        ),
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.medical_services_rounded),
        title: "Doctors",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
        routeAndNavigatorSettings: RouteAndNavigatorSettings(
          initialRoute: "/",
          routes: {"/second": (final context) => const DoctorsScreen()},
        ),
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.health_and_safety_rounded),
        title: "Health",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
        routeAndNavigatorSettings: RouteAndNavigatorSettings(
          initialRoute: "/",
          routes: {"/third": (final context) => const HealthScreen()},
        ),
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.chat_bubble_rounded),
        title: "Chat",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.account_circle_rounded),
        title: "Profile",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
        routeAndNavigatorSettings: RouteAndNavigatorSettings(
          initialRoute: "/",
          routes: {"/fifth": (final context) => const PatientProfileScreen()},
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: _controller,
      screens: _screens,
      items: _navBarItems(),
      handleAndroidBackButtonPress: true,
      resizeToAvoidBottomInset: true,
      stateManagement: true,
      hideNavigationBarWhenKeyboardAppears: true,
      padding: const EdgeInsets.only(top: 8),
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF2D3748)
          : Colors.white,
      isVisible: true,
      animationSettings: const NavBarAnimationSettings(
        navBarItemAnimation: ItemAnimationSettings(
          duration: Duration(milliseconds: 400),
          curve: Curves.ease,
        ),
        screenTransitionAnimation: ScreenTransitionAnimationSettings(
          animateTabTransition: true,
          duration: Duration(milliseconds: 300),
        ),
      ),
      confineToSafeArea: true,
      navBarHeight: 65,
      navBarStyle: NavBarStyle.style12, // Beautiful style with floating effect
    );
  }
}
