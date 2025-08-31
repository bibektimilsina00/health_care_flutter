import 'package:health_care/app/api_client/api_client.dart';
import 'package:health_care/app/services/biometric_service.dart';
import 'package:health_care/app/services/connectivity_service.dart';
import 'package:health_care/app/services/secure_storage_service.dart';
import 'package:health_care/app/services/location_service.dart';
import 'package:health_care/app/services/shared_preferences_service.dart';
import 'package:health_care/app/services/websocket_service.dart';
import 'package:health_care/app/services/notification_service.dart';
import 'package:health_care/core/apis/auth_api.dart';
import 'package:health_care/core/apis/doctor_api.dart';
import 'package:health_care/core/apis/patient_api.dart';
import 'package:health_care/core/apis/ai_api.dart';
import 'package:health_care/core/apis/chat_api.dart';
import 'package:health_care/core/notifiers/auth/auth_notifiers.dart';
import 'package:health_care/core/notifiers/doctor/doctor_notifier.dart';
import 'package:health_care/core/notifiers/patient/patient_notifier.dart';
import 'package:health_care/core/notifiers/ai/ai_notifier.dart';
import 'package:health_care/core/notifiers/chat/chat_notifier.dart';
import 'package:health_care/core/notifiers/theme/theme_notifiers.dart';

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Reset GetIt to avoid duplicate registrations during hot restart
  if (getIt.isRegistered<ChatNotifier>()) {
    await getIt.reset();
  }

  // Register Api Client
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferencesService>(
    SharedPreferencesService(prefs),
  );

  getIt.registerSingleton<ConnectivityService>(ConnectivityService());
  getIt.registerSingleton<BiometricService>(BiometricService());
  getIt.registerSingleton<SecureStorageService>(SecureStorageService());
  getIt.registerSingleton<LocationService>(LocationService());
  getIt.registerSingleton<WebSocketService>(WebSocketService());
  getIt.registerSingleton<NotificationService>(NotificationService());

  // API Clients
  getIt.registerSingleton<ApiClient>(
    ApiClient(sharedPrefsService: getIt<SharedPreferencesService>()),
  );

  // APIs
  getIt.registerSingleton<AuthApi>(AuthApi(getIt<ApiClient>()));
  getIt.registerSingleton<DoctorApi>(DoctorApi(getIt<ApiClient>()));
  getIt.registerSingleton<PatientApi>(PatientApi(getIt<ApiClient>()));
  getIt.registerSingleton<AiApi>(AiApi(getIt<ApiClient>()));
  getIt.registerSingleton<ChatApi>(ChatApi(getIt<ApiClient>()));

  // Notifiers
  getIt.registerLazySingleton<ThemeNotifier>(() => ThemeNotifier());

  getIt.registerLazySingleton<AuthNotifier>(
    () => AuthNotifier(
      authApi: getIt<AuthApi>(),
      storageService: getIt<SharedPreferencesService>(),
      secureStorageService: getIt<SecureStorageService>(),
    ),
  );

  getIt.registerLazySingleton<DoctorNotifier>(
    () => DoctorNotifier(doctorApi: getIt<DoctorApi>()),
  );

  getIt.registerLazySingleton<PatientNotifier>(
    () => PatientNotifier(patientApi: getIt<PatientApi>()),
  );

  getIt.registerLazySingleton<AiNotifier>(
    () => AiNotifier(aiApi: getIt<AiApi>()),
  );

  getIt.registerLazySingleton<ChatNotifier>(
    () => ChatNotifier(
      chatApi: getIt<ChatApi>(),
      webSocketService: getIt<WebSocketService>(),
    ),
  );
}
