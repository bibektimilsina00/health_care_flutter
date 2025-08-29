import 'package:attedence_system/app/services/biometric_service.dart';
import 'package:attedence_system/app/services/secure_storage_service.dart';
import 'package:attedence_system/app/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';

import '../auth/auth_notifiers.dart';

class BiometricNotifier extends ChangeNotifier {
  final BiometricService _biometricService;
  final SecureStorageService _secureStorageService;
  final AuthNotifier _authNotifier;
  final SharedPreferencesService _sharedPreferencesService;

  BiometricNotifier(
    this._biometricService,
    this._secureStorageService,
    this._authNotifier,
    this._sharedPreferencesService,
  );

  bool _isBiometricAvailable = false;
  bool get isBiometricAvailable => _isBiometricAvailable;

  bool _isBiometricSetup = false;
  bool get isBiometricSetup => _isBiometricSetup;

  // Getter for settings screen to check if biometrics are enabled
  bool get isBiometricEnabled => _isBiometricSetup;

  Future<void> checkBiometricAvailability() async {
    _isBiometricAvailable = await _biometricService.canCheckBiometrics;
    _isBiometricSetup = _sharedPreferencesService.getBiometricSetupStatus();
    notifyListeners();
  }

  Future<bool> setupBiometrics() async {
    final isAuthenticated = await _biometricService.authenticate();
    if (isAuthenticated) {
      _sharedPreferencesService.setBiometricSetupStatus(true);
      _isBiometricSetup = true;
      notifyListeners();
    }
    return isAuthenticated;
  }

  Future<void> authenticateWithBiometric() async {
    final isAuthenticated = await _biometricService.authenticate();
    if (isAuthenticated) {
      final credentials = await _secureStorageService.getCredentials();
      final email = credentials['email'];
      final password = credentials['password'];
      if (email != null && password != null) {
        await _authNotifier.login(email, password);
      }
    }
  }

  Future<void> disableBiometrics() async {
    _sharedPreferencesService.setBiometricSetupStatus(false);
    _isBiometricSetup = false;
    // Clear stored credentials when disabling biometrics for security
    await _secureStorageService.deleteCredentials();
    notifyListeners();
  }
}
