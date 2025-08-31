import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:get_it/get_it.dart';

import '../../../core/notifiers/doctor/doctor_notifier.dart';
import '../../../core/notifiers/chat/chat_notifier.dart';
import 'home/doctor_home_screen.dart';
import 'patients/doctor_patients_screen.dart';
import 'schedule/doctor_schedule_screen.dart';
import 'profile/doctor_profile_screen.dart';
import 'chat/doctor_chat_list_screen.dart';

class DoctorDashboard extends StatefulWidget {
  const DoctorDashboard({super.key});

  @override
  State<DoctorDashboard> createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  late PersistentTabController _controller;

  final List<Widget> _screens = [
    const DoctorHomeScreen(),
    const DoctorPatientsScreen(),
    const DoctorScheduleScreen(),
    const DoctorChatListScreen(),
    const DoctorProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);

    // Load initial data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DoctorNotifier>().loadConsultationRequests();
    });
  }

  List<PersistentBottomNavBarItem> _navBarItems() {
    final theme = Theme.of(context);

    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.dashboard_rounded),
        title: "Home",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.people_rounded),
        title: "Patients",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.calendar_month_rounded),
        title: "Schedule",
        activeColorPrimary: theme.primaryColor,
        inactiveColorPrimary: Colors.grey,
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
