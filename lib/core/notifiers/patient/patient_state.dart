import 'package:health_care/core/notifiers/base_state.dart';
import 'package:health_care/core/model/patient/patient_data_model.dart';
import 'package:health_care/core/model/patient/health_prediction_model.dart';
import 'package:health_care/core/model/patient/consultation_model.dart';

class PatientState extends BaseState {
  final LifestyleDataModel? lifestyleData;
  final List<HealthPredictionModel> healthPredictions;
  final List<ConsultationModel> consultations;
  final List<MedicalRecordModel> medicalRecords;
  final List<HealthMetricsModel> healthMetrics;
  final HealthSummaryModel? healthSummary;
  final PatientProfileModel? profile;

  const PatientState({
    super.status,
    super.error,
    this.lifestyleData,
    this.healthPredictions = const [],
    this.consultations = const [],
    this.medicalRecords = const [],
    this.healthMetrics = const [],
    this.healthSummary,
    this.profile,
  });

  factory PatientState.initial() => const PatientState();

  factory PatientState.loading() => const PatientState(status: Status.loading);

  factory PatientState.error(String error) => PatientState(
        status: Status.failure,
        error: error,
      );

  @override
  PatientState copyWith({
    Status? status,
    String? error,
    LifestyleDataModel? lifestyleData,
    List<HealthPredictionModel>? healthPredictions,
    List<ConsultationModel>? consultations,
    List<MedicalRecordModel>? medicalRecords,
    List<HealthMetricsModel>? healthMetrics,
    HealthSummaryModel? healthSummary,
    PatientProfileModel? profile,
  }) {
    return PatientState(
      status: status ?? this.status,
      error: error ?? this.error,
      lifestyleData: lifestyleData ?? this.lifestyleData,
      healthPredictions: healthPredictions ?? this.healthPredictions,
      consultations: consultations ?? this.consultations,
      medicalRecords: medicalRecords ?? this.medicalRecords,
      healthMetrics: healthMetrics ?? this.healthMetrics,
      healthSummary: healthSummary ?? this.healthSummary,
      profile: profile ?? this.profile,
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        lifestyleData,
        healthPredictions,
        consultations,
        medicalRecords,
        healthMetrics,
        healthSummary,
        profile,
      ];
}
