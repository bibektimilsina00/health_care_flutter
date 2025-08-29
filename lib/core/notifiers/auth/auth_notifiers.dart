import 'package:attedence_system/app/services/secure_storage_service.dart';
import 'package:attedence_system/app/services/location_service.dart';
import 'package:attedence_system/core/apis/auth_api.dart';

import '../../../app/services/shared_preferences_service.dart';
import '../base_notifier.dart';

import 'auth_state.dart';

class AuthNotifier extends BaseNotifier<AuthState> {
  final AuthApi authApi;
  final SharedPreferencesService storageService;
  final SecureStorageService secureStorageService;
  final LocationService locationService;

  AuthNotifier({
    required this.authApi,
    required this.storageService,
    required this.secureStorageService,
    required this.locationService,
  }) : super(const AuthState());

  Future<void> login(String email, String password) async {
    await handleAsyncOperation(() async {
      final locationData = await locationService.getLocation();
      if (locationData == null) {
        throw Exception('Location not available');
      }

      final authResponse = await authApi.login(
        email,
        password,
        locationData.latitude!,
        locationData.longitude!,
      );

      storageService.setUserToken(authResponse.token);
      await secureStorageService.saveCredentials(email, password);
      await storageService.setIsFirstLogin(false);
      updateState(state.copyWith(isLoggedIn: true));
    });
  }

  bool getIsFirstLogin() {
    return storageService.getIsFirstLogin();
  }

  Future<void> logout() async {
    await handleAsyncOperation(() async {
      await storageService.clearUserToken();
      updateState(state.copyWith(isLoggedIn: false));
    });
  }
}
