import 'package:health_care/core/apis/base_api.dart';
import 'package:health_care/core/model/auth/login_response_model.dart';
import 'package:health_care/core/model/auth/register_response_model.dart';

import '../../app/routes/api_routes.dart';
import '../model/user/user_model.dart';

class AuthApi extends BaseApi {
  AuthApi(super.apiClient);

  Future<LoginResponseModel> login(String email, String password) async {
    return handleApiCall(() async {
      final response = await apiClient.post(
        ApiRoutes.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      return LoginResponseModel.fromJson(response.data);
    }, errorMessage: 'Failed to login');
  }

  Future<RegisterResponseModel> register({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
    required String role, // 'patient' or 'doctor'
    required String dateOfBirth,
    required String gender,
    // Doctor specific fields (optional for patients)
    String? specialization,
    String? medicalLicense,
    int? yearsOfExperience,
    String? bio,
    String? location,
  }) async {
    return handleApiCall(() async {
      final data = {
        'email': email,
        'password': password,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'role': role,
        'date_of_birth': dateOfBirth,
        'gender': gender,
      };

      // Add doctor-specific fields if provided
      if (specialization != null) data['specialization'] = specialization;
      if (medicalLicense != null) data['medical_license'] = medicalLicense;
      if (yearsOfExperience != null) data['years_of_experience'] = yearsOfExperience.toString();
      if (bio != null) data['bio'] = bio;
      if (location != null) data['location'] = location;

      final response = await apiClient.post(ApiRoutes.register, data: data);
      return RegisterResponseModel.fromJson(response.data);
    }, errorMessage: 'Failed to register');
  }

  Future<void> verifyDoctor({
    required int doctorId,
    required String medicalLicense,
    required String specialization,
  }) async {
    return handleApiCall(() async {
      await apiClient.post(
        ApiRoutes.verifyDoctor,
        data: {
          'doctor_id': doctorId,
          'medical_license': medicalLicense,
          'specialization': specialization,
        },
      );
    }, errorMessage: 'Failed to verify doctor');
  }

  Future<void> logout() async {
    return handleApiCall(() async {
      // Clear token from storage (handled in AuthNotifier)
    }, errorMessage: 'Failed to logout');
  }

  Future<UserProfileModel> getCurrentUser() async {
    return handleApiCall(() async {
      final response = await apiClient.get('/auth/me');
      return UserProfileModel.fromJson(response.data['user']);
    }, errorMessage: 'Failed to get current user');
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    return handleApiCall(() async {
      await apiClient.post(
        '/auth/change-password',
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
        },
      );
    }, errorMessage: 'Failed to change password');
  }

  Future<void> forgotPassword(String email) async {
    return handleApiCall(() async {
      await apiClient.post(
        '/auth/forgot-password',
        data: {'email': email},
      );
    }, errorMessage: 'Failed to send password reset email');
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    return handleApiCall(() async {
      await apiClient.post(
        '/auth/reset-password',
        data: {
          'token': token,
          'new_password': newPassword,
        },
      );
    }, errorMessage: 'Failed to reset password');
  }
}
