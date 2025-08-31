import 'package:health_care/app/dependency_injection.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../core/notifiers/auth/auth_notifiers.dart';
import '../../core/notifiers/theme/theme_notifiers.dart';
import '../../core/notifiers/doctor/doctor_notifier.dart';
import '../../core/notifiers/patient/patient_notifier.dart';
import '../../core/notifiers/ai/ai_notifier.dart';
import '../../core/notifiers/chat/chat_notifier.dart';

class AppProvider {
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider.value(value: getIt<ThemeNotifier>()),
    ChangeNotifierProvider.value(value: getIt<AuthNotifier>()),
    ChangeNotifierProvider.value(value: getIt<DoctorNotifier>()),
    ChangeNotifierProvider.value(value: getIt<PatientNotifier>()),
    ChangeNotifierProvider.value(value: getIt<AiNotifier>()),
    ChangeNotifierProvider.value(value: getIt<ChatNotifier>()),
  ];
}
