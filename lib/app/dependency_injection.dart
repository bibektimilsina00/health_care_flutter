import 'package:attedence_system/app/api_client/api_client.dart';
import 'package:attedence_system/app/services/biometric_service.dart';
import 'package:attedence_system/app/services/connectivity_service.dart';
import 'package:attedence_system/app/services/secure_storage_service.dart';
import 'package:attedence_system/app/services/location_service.dart';
import 'package:attedence_system/app/services/shared_preferences_service.dart';
import 'package:attedence_system/core/apis/attendance_api.dart';
import 'package:attedence_system/core/apis/attedence_api.dart';
import 'package:attedence_system/core/apis/profile_api.dart';
import 'package:attedence_system/core/notifiers/attedence/attedence_notifier.dart';
import 'package:attedence_system/core/notifiers/biometric/biometric_notifier.dart';

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/apis/auth_api.dart';
import '../core/apis/dashbord_api.dart';
import '../core/notifiers/auth/auth_notifiers.dart';
import '../core/notifiers/dashboard/dashboard_notifier.dart';
import '../core/notifiers/profile/profile_notifier.dart';
import '../core/notifiers/task/task_notifier.dart';
import '../core/notifiers/theme/theme_notifiers.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Services
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferencesService>(
    SharedPreferencesService(prefs),
  );

  getIt.registerSingleton<ConnectivityService>(ConnectivityService());


  getIt.registerSingleton<BiometricService>(BiometricService());

  getIt.registerSingleton<SecureStorageService>(SecureStorageService());
  getIt.registerSingleton<LocationService>(LocationService());

  // API Clients
  getIt.registerSingleton<ApiClient>(
    ApiClient(sharedPrefsService: getIt<SharedPreferencesService>()),
  );

  // APIs
  getIt.registerSingleton<ProfileApi>(ProfileApi(getIt<ApiClient>()));
  getIt.registerSingleton<AuthApi>(AuthApi(getIt<ApiClient>()));
  getIt.registerSingleton<AttedenceApi>(AttedenceApi(getIt<ApiClient>()));
  getIt.registerSingleton<DashboardApi>(DashboardApi(getIt<ApiClient>()));
  getIt.registerSingleton<AttendanceApi>(AttendanceApi(getIt<ApiClient>()));

  // Notifiers

  getIt.registerLazySingleton<ThemeNotifier>(() => ThemeNotifier());

  getIt.registerLazySingleton<ProfileNotifier>(
    () => ProfileNotifier(getIt<ProfileApi>()),
  );

  getIt.registerLazySingleton<AuthNotifier>(
    () => AuthNotifier(
      authApi: getIt<AuthApi>(),
      storageService: getIt<SharedPreferencesService>(),
      secureStorageService: getIt<SecureStorageService>(),
      locationService: getIt<LocationService>(),
    ),
  );

  getIt.registerLazySingleton<AttedenceNotifier>(
    () => AttedenceNotifier(
      attedenceApi: getIt<AttedenceApi>(),
      locationService: getIt<LocationService>(),
    ),
  );

  getIt.registerLazySingleton<TaskNotifier>(() => TaskNotifier());

  getIt.registerLazySingleton<DashboardNotifier>(
    () => DashboardNotifier(getIt<DashboardApi>(), getIt<AttendanceApi>()),
  );

  getIt.registerLazySingleton<BiometricNotifier>(
    () => BiometricNotifier(
      getIt<BiometricService>(),
      getIt<SecureStorageService>(),
      getIt<AuthNotifier>(),
      getIt<SharedPreferencesService>(),
    ),
  );
}
