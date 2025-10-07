import 'package:health_care/app/routes/api_routes.dart';
import 'package:health_care/core/model/doctor/doctor_model.dart';
import 'package:health_care/core/model/doctor/doctor_recommendation_model.dart';
import 'package:health_care/core/model/doctor/consultation_request_model.dart';
import 'package:health_care/core/model/doctor/rating_model.dart';
import 'base_api.dart';

class DoctorApi extends BaseApi {
  DoctorApi(super.apiClient);

  Future<DoctorRecommendationResponse> getDoctorRecommendations({
    required Map<String, dynamic> lifestyleData,
  }) async {
    return handleApiCall(() async {
      final response = await apiClient.post(
        ApiRoutes.doctorsRecommend,
        data: {'lifestyle_data': lifestyleData},
      );
      return DoctorRecommendationResponse.fromJson(response.data);
    }, errorMessage: 'Failed to get doctor recommendations');
  }

  Future<DoctorSearchResponse> searchDoctors({
    String? specialization,
    String? location,
    double? minRating,
    double? maxConsultationFee,
    List<String>? languages,
    String? availability,
    int page = 1,
    int perPage = 10,
  }) async {
    return handleApiCall(() async {
      final queryParams = <String, dynamic>{'page': page, 'per_page': perPage};

      if (specialization != null) {
        queryParams['specialization'] = specialization;
      }
      if (location != null) queryParams['location'] = location;
      if (minRating != null) queryParams['min_rating'] = minRating;
      if (maxConsultationFee != null) {
        queryParams['max_consultation_fee'] = maxConsultationFee;
      }
      if (languages != null) queryParams['languages'] = languages;
      if (availability != null) queryParams['availability'] = availability;

      final response = await apiClient.get(
        ApiRoutes.doctorsSearch,
        queryParameters: queryParams,
      );
      return DoctorSearchResponse.fromJson(response.data);
    }, errorMessage: 'Failed to search doctors');
  }

  Future<TopRatedDoctorsResponse> getTopRatedDoctors({
    int limit = 10,
    String? specialization,
  }) async {
    return handleApiCall(() async {
      final queryParams = <String, dynamic>{'limit': limit};
      if (specialization != null) {
        queryParams['specialization'] = specialization;
      }

      final response = await apiClient.get(
        ApiRoutes.doctorsTopRated,
        queryParameters: queryParams,
      );
      return TopRatedDoctorsResponse.fromJson(response.data);
    }, errorMessage: 'Failed to get top-rated doctors');
  }

  Future<DoctorsByConditionResponse> getDoctorsByCondition(
    String condition,
  ) async {
    return handleApiCall(() async {
      final response = await apiClient.get(
        ApiRoutes.doctorsByCondition,
        queryParameters: {'condition': condition},
      );
      return DoctorsByConditionResponse.fromJson(response.data);
    }, errorMessage: 'Failed to get doctors for condition');
  }

  Future<RatingResponse> rateDoctor({
    required int doctorId,
    required int consultationId,
    required int rating,
    String? review,
    int? communicationRating,
    int? expertiseRating,
    int? timelinessRating,
  }) async {
    return handleApiCall(() async {
      final data = {
        'doctor_id': doctorId,
        'consultation_id': consultationId,
        'rating': rating,
      };

      if (communicationRating != null) {
        data['communication_rating'] = communicationRating;
      }
      if (expertiseRating != null) data['expertise_rating'] = expertiseRating;
      if (timelinessRating != null) {
        data['timeliness_rating'] = timelinessRating;
      }

      final response = await apiClient.post(ApiRoutes.rateDoctor, data: data);
      return RatingResponse.fromJson(response.data);
    }, errorMessage: 'Failed to rate doctor');
  }

  // Doctor-specific endpoints (for doctor users)
  Future<ConsultationRequestsResponse> getDoctorRequests() async {
    return handleApiCall(() async {
      final response = await apiClient.get(ApiRoutes.doctorRequests);
      return ConsultationRequestsResponse.fromJson(response.data);
    }, errorMessage: 'Failed to get consultation requests');
  }

  Future<void> acceptConsultationRequest(int requestId) async {
    return handleApiCall(() async {
      await apiClient.post(
        ApiRoutes.acceptRequest,
        data: {'request_id': requestId},
      );
    }, errorMessage: 'Failed to accept consultation request');
  }

  Future<void> rejectConsultationRequest(int requestId, String reason) async {
    return handleApiCall(() async {
      await apiClient.post(
        ApiRoutes.rejectRequest,
        data: {'request_id': requestId, 'reason': reason},
      );
    }, errorMessage: 'Failed to reject consultation request');
  }

  Future<PatientRecordsResponse> getPatientRecords(int patientId) async {
    return handleApiCall(() async {
      final response = await apiClient.get(
        '${ApiRoutes.doctorPatient}/$patientId',
      );
      return PatientRecordsResponse.fromJson(response.data);
    }, errorMessage: 'Failed to get patient records');
  }
}
