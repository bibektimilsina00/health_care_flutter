import 'package:attedence_system/core/apis/base_api.dart';
import 'package:attedence_system/core/model/login_response_model.dart';

import '../../app/routes/api_routes.dart';

class AuthApi extends BaseApi {
  AuthApi(super.apiClient);

  Future<LoginResponseModel> login(
      String email, String password, double latitude, double longitude) async {
    return handleApiCall(() async {
      final response = await apiClient.post(
        ApiRoutes.login,
        data: {
          'email': email,
          'password': password,
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      return LoginResponseModel.fromJson(response.data['data']);
    });
  }

  Future<void> logout() async {
    // Call the logout API
  }

  Future<void> register(String email, String password) async {
    // Call the register API
  }
}
