import 'package:attedence_system/app/api_client/api_client.dart';
import 'package:attedence_system/app/exceptions/exceptions.dart';
import 'package:dio/dio.dart';

abstract class BaseApi {
  final ApiClient apiClient;

  BaseApi(this.apiClient);

  Future<T> handleApiCall<T>(Future<T> Function() apiCall, {String? errorMessage}) async {
    try {
      return await apiCall();
    } on DioException catch (error) {
      String message = errorMessage ?? 'An API error occurred';

      if (error.response != null) {
      final data = error.response?.data;
      final statusCode = error.response?.statusCode;

      // Customize message based on status code
      switch (statusCode) {
        case 400:
        message = 'Bad request. Please check your input.';
        break;
        case 401:
        message = 'Unauthorized request. Please login again.';
        break;
        case 403:
        message = 'You do not have permission to perform this action.';
        break;
        case 404:
        message = 'Requested resource not found.';
        break;
        case 422:
        message = 'Unprocessable entity. Please check your data.';
        break;
        default:
        if (statusCode != null && statusCode >= 500) {
          message = 'Server error. Please try again later.';
        }
      }

      // Only use server message if not 401 or 5xx
      if (statusCode != 401 && (statusCode == null || statusCode < 500)) {
        if (data is Map<String, dynamic>) {
        message = data['message'] ??
          data['error'] ??
          data['detail'] ??
          message;
        } else if (data is String) {
        message = data;
        }
      }
      } else if (error.message != null) {
      message = error.message!;
      }

      throw AppExceptions(message);
    } catch (error) {
      throw AppExceptions(errorMessage ?? 'An unexpected error occurred');
    }
  }
}
