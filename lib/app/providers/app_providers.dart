import 'package:attedence_system/app/dependency_injection.dart';
import 'package:attedence_system/core/apis/leave_api.dart';
import 'package:attedence_system/core/notifiers/attedence/attedence_notifier.dart';
import 'package:attedence_system/core/notifiers/biometric/biometric_notifier.dart';
import 'package:attedence_system/core/notifiers/leave/leave_notifier.dart';
import 'package:attedence_system/core/notifiers/task/task_notifier.dart';

import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../core/notifiers/auth/auth_notifiers.dart';
import '../../core/notifiers/dashboard/dashboard_notifier.dart';
import '../../core/notifiers/profile/profile_notifier.dart';
import '../../core/notifiers/theme/theme_notifiers.dart';

class AppProvider {
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider.value(value: getIt<ThemeNotifier>()),
    ChangeNotifierProvider.value(value: getIt<AuthNotifier>()),
    ChangeNotifierProvider.value(value: getIt<ProfileNotifier>()),
    ChangeNotifierProvider.value(value: getIt<TaskNotifier>()),
    ChangeNotifierProvider.value(value: getIt<DashboardNotifier>()),
    ChangeNotifierProvider.value(value: getIt<AttedenceNotifier>()),
    ChangeNotifierProvider.value(value: getIt<BiometricNotifier>()),
     ChangeNotifierProvider(
      create: (_) => LeaveNotifier(LeaveApi(getIt())), // Provide ApiClient from getIt
    ),
  ];
}
