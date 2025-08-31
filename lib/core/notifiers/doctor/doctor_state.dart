import 'package:health_care/core/notifiers/base_state.dart';
import 'package:health_care/core/model/doctor/doctor_model.dart';
import 'package:health_care/core/model/doctor/doctor_recommendation_model.dart';
import 'package:health_care/core/model/doctor/consultation_request_model.dart';

class DoctorState extends BaseState {
  final List<DoctorModel> searchResults;
  final List<DoctorRecommendationModel> recommendations;
  final List<DoctorModel> topRatedDoctors;
  final List<ConsultationRequestModel> consultationRequests;
  final List<PatientRecordModel> patientRecords;
  final int currentPage;
  final int totalCount;
  final bool hasMoreData;

  const DoctorState({
    super.status,
    super.error,
    this.searchResults = const [],
    this.recommendations = const [],
    this.topRatedDoctors = const [],
    this.consultationRequests = const [],
    this.patientRecords = const [],
    this.currentPage = 1,
    this.totalCount = 0,
    this.hasMoreData = true,
  });

  factory DoctorState.initial() => const DoctorState();

  factory DoctorState.loading() => const DoctorState(status: Status.loading);

  factory DoctorState.error(String error) => DoctorState(
        status: Status.failure,
        error: error,
      );

  @override
  DoctorState copyWith({
    Status? status,
    String? error,
    List<DoctorModel>? searchResults,
    List<DoctorRecommendationModel>? recommendations,
    List<DoctorModel>? topRatedDoctors,
    List<ConsultationRequestModel>? consultationRequests,
    List<PatientRecordModel>? patientRecords,
    int? currentPage,
    int? totalCount,
    bool? hasMoreData,
  }) {
    return DoctorState(
      status: status ?? this.status,
      error: error ?? this.error,
      searchResults: searchResults ?? this.searchResults,
      recommendations: recommendations ?? this.recommendations,
      topRatedDoctors: topRatedDoctors ?? this.topRatedDoctors,
      consultationRequests: consultationRequests ?? this.consultationRequests,
      patientRecords: patientRecords ?? this.patientRecords,
      currentPage: currentPage ?? this.currentPage,
      totalCount: totalCount ?? this.totalCount,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        searchResults,
        recommendations,
        topRatedDoctors,
        consultationRequests,
        patientRecords,
        currentPage,
        totalCount,
        hasMoreData,
      ];
}
