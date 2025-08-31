import 'package:health_care/app/enum/status.dart';
import 'package:health_care/core/apis/doctor_api.dart';
import 'package:health_care/core/notifiers/base_notifier.dart';
import 'package:health_care/core/model/doctor/doctor_model.dart';
import 'package:health_care/core/model/doctor/doctor_recommendation_model.dart';
import 'package:health_care/core/model/doctor/consultation_request_model.dart';
import 'doctor_state.dart';

class DoctorNotifier extends BaseNotifier<DoctorState> {
  final DoctorApi doctorApi;

  DoctorNotifier({required this.doctorApi}) : super(DoctorState.initial());

  Future<void> loadConsultationRequests() async {
    await handleAsyncOperation(() async {
      final requests = await doctorApi.getDoctorRequests();
      updateState(state.copyWith(consultationRequests: requests.requests));
    });
  }

  Future<void> getDoctorRecommendations({
    required Map<String, dynamic> lifestyleData,
  }) async {
    await handleAsyncOperation(() async {
      final response = await doctorApi.getDoctorRecommendations(
        lifestyleData: lifestyleData,
      );

      updateState(state.copyWith(recommendations: response.recommendations));
    });
  }

  Future<void> searchDoctors({
    String? specialization,
    String? location,
    double? minRating,
    double? maxConsultationFee,
    List<String>? languages,
    String? availability,
    int page = 1,
    bool loadMore = false,
  }) async {
    if (!loadMore) {
      setLoading();
    }

    await handleAsyncOperation(() async {
      final response = await doctorApi.searchDoctors(
        specialization: specialization,
        location: location,
        minRating: minRating,
        maxConsultationFee: maxConsultationFee,
        languages: languages,
        availability: availability,
        page: page,
        perPage: 10,
      );

      List<DoctorModel> newDoctors;
      if (loadMore && page > 1) {
        newDoctors = [...state.searchResults, ...response.doctors];
      } else {
        newDoctors = response.doctors;
      }

      updateState(
        state.copyWith(
          searchResults: newDoctors,
          currentPage: page,
          totalCount: response.totalCount,
          hasMoreData: newDoctors.length < response.totalCount,
        ),
      );
    }, showLoading: !loadMore);
  }

  Future<void> getTopRatedDoctors({
    int limit = 10,
    String? specialization,
  }) async {
    await handleAsyncOperation(() async {
      final response = await doctorApi.getTopRatedDoctors(
        limit: limit,
        specialization: specialization,
      );

      updateState(state.copyWith(topRatedDoctors: response.doctors));
    });
  }

  Future<void> getDoctorsByCondition(String condition) async {
    await handleAsyncOperation(() async {
      final response = await doctorApi.getDoctorsByCondition(condition);

      updateState(state.copyWith(searchResults: response.doctors));
    });
  }

  Future<void> rateDoctor({
    required int doctorId,
    required int consultationId,
    required int rating,
    String? review,
    int? communicationRating,
    int? expertiseRating,
    int? timelinessRating,
  }) async {
    await handleAsyncOperation(() async {
      await doctorApi.rateDoctor(
        doctorId: doctorId,
        consultationId: consultationId,
        rating: rating,
        review: review,
        communicationRating: communicationRating,
        expertiseRating: expertiseRating,
        timelinessRating: timelinessRating,
      );
    });
  }

  // Doctor-specific methods (for doctor users)
  Future<void> getConsultationRequests() async {
    await handleAsyncOperation(() async {
      final response = await doctorApi.getDoctorRequests();

      updateState(state.copyWith(consultationRequests: response.requests));
    });
  }

  Future<void> acceptConsultationRequest(int requestId) async {
    await handleAsyncOperation(() async {
      await doctorApi.acceptConsultationRequest(requestId);

      // Remove the accepted request from the list
      final updatedRequests = state.consultationRequests
          .where((request) => request.id != requestId)
          .toList();

      updateState(state.copyWith(consultationRequests: updatedRequests));
    });
  }

  Future<void> rejectConsultationRequest(int requestId, String reason) async {
    await handleAsyncOperation(() async {
      await doctorApi.rejectConsultationRequest(requestId, reason);

      // Remove the rejected request from the list
      final updatedRequests = state.consultationRequests
          .where((request) => request.id != requestId)
          .toList();

      updateState(state.copyWith(consultationRequests: updatedRequests));
    });
  }

  Future<void> getPatientRecords(int patientId) async {
    await handleAsyncOperation(() async {
      final response = await doctorApi.getPatientRecords(patientId);

      updateState(state.copyWith(patientRecords: response.patientRecords));
    });
  }

  void clearSearchResults() {
    updateState(
      state.copyWith(
        searchResults: [],
        currentPage: 1,
        totalCount: 0,
        hasMoreData: true,
      ),
    );
  }

  void clearRecommendations() {
    updateState(state.copyWith(recommendations: []));
  }

  // Getters
  List<DoctorModel> get searchResults => state.searchResults;
  List<DoctorRecommendationModel> get recommendations => state.recommendations;
  List<DoctorModel> get topRatedDoctors => state.topRatedDoctors;
  List<ConsultationRequestModel> get consultationRequests =>
      state.consultationRequests;
  List<PatientRecordModel> get patientRecords => state.patientRecords;
  bool get hasMoreData => state.hasMoreData;
  int get currentPage => state.currentPage;
}
