import 'package:health_care/app/services/secure_storage_service.dart';
import 'package:health_care/core/apis/auth_api.dart';

import '../../../app/services/shared_preferences_service.dart';
import '../base_notifier.dart';

import 'auth_state.dart';

class AuthNotifier extends BaseNotifier<AuthState> {
  final AuthApi authApi;
  final SharedPreferencesService storageService;
  final SecureStorageService secureStorageService;

  AuthNotifier({
    required this.authApi,
    required this.storageService,
    required this.secureStorageService,
  }) : super(const AuthState());

  Future<void> login(String email, String password) async {
    await handleAsyncOperation(() async {
      final authResponse = await authApi.login(email, password);

      await  storageService.setUserToken(authResponse.accessToken);
      updateState(
        AuthState.authenticated(
          accessToken: authResponse.accessToken,
          user: authResponse.user,
        ),
      );
    });
  }

  Future<void> register({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String role,
    required String dateOfBirth,
    required String gender,
    // Optional doctor fields
    String? specialization,
    String? medicalLicense,
    int? yearsOfExperience,
    String? bio,
    String? location,
  }) async {
    await handleAsyncOperation(() async {
      final registerResponse = await authApi.register(
        email: email,
        password: password,
        fullName: fullName,
        phoneNumber: phoneNumber,
        role: role,
        dateOfBirth: dateOfBirth,
        gender: gender,
        specialization: specialization,
        medicalLicense: medicalLicense,
        yearsOfExperience: yearsOfExperience,
        bio: bio,
        location: location,
      );

      // Store token and user data
      await storageService.setUserToken(registerResponse.data.accessToken);

      await secureStorageService.saveCredentials(email, password);

      updateState(
        AuthState.authenticated(
          accessToken: registerResponse.data.accessToken,
          user: registerResponse.data.user,
        ),
      );
    });
  }

  Future<void> logout() async {
    await handleAsyncOperation(() async {
      await storageService.clearUserData();
      await secureStorageService.deleteCredentials();

      updateState(AuthState.unauthenticated());
    });
  }

  bool checkAuthStatus() {
    final token = storageService.getUserToken();
    return token != null;
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await handleAsyncOperation(() async {
      await authApi.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
    });
  }

  Future<void> forgotPassword(String email) async {
    await handleAsyncOperation(() async {
      await authApi.forgotPassword(email);
    });
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await handleAsyncOperation(() async {
      await authApi.resetPassword(token: token, newPassword: newPassword);
    });
  }

  Future<void> loadUserProfile() async {
    await handleAsyncOperation(() async {
      final userProfile = await authApi.getCurrentUser();

      updateState(state.copyWith(userProfile: userProfile));
    });
  }
}
