import 'package:health_care/app/enum/status.dart';
import 'package:health_care/core/apis/patient_api.dart';
import 'package:health_care/core/notifiers/base_notifier.dart';
import 'package:health_care/core/model/patient/patient_data_model.dart';
import 'package:health_care/core/model/patient/health_prediction_model.dart';
import 'package:health_care/core/model/patient/consultation_model.dart';
import 'patient_state.dart';

class PatientNotifier extends BaseNotifier<PatientState> {
  final PatientApi patientApi;

  PatientNotifier({required this.patientApi}) : super(PatientState.initial());

  Future<void> loadPatientData() async {
    await handleAsyncOperation(() async {
      final response = await patientApi.getPatientProfile();
      updateState(state.copyWith(profile: response.profile));
    });
  }

  Future<void> loadConsultationHistory() async {
    await handleAsyncOperation(() async {
      final consultations = await patientApi.getConsultationHistory();
      updateState(state.copyWith(consultations: consultations));
    });
  }

  Future<void> submitPatientData({
    required Map<String, dynamic> lifestyleData,
    Map<String, dynamic>? medicalHistory,
  }) async {
    await handleAsyncOperation(() async {
      await patientApi.submitPatientData(
        lifestyleData: lifestyleData,
        medicalHistory: medicalHistory,
      );

      // Update state with the submitted lifestyle data
      final lifestyleDataModel = LifestyleDataModel.fromJson(lifestyleData);
      updateState(state.copyWith(lifestyleData: lifestyleDataModel));
    });
  }

  Future<void> getHealthPredictions() async {
    await handleAsyncOperation(() async {
      final response = await patientApi.getHealthPredictions();

      updateState(state.copyWith(healthPredictions: response.predictions));
    });
  }

  Future<void> requestConsultation({
    required int doctorId,
    required String subject,
    required String description,
    String urgency = 'normal',
  }) async {
    await handleAsyncOperation(() async {
      await patientApi.requestConsultation(
        doctorId: doctorId,
        subject: subject,
        description: description,
        urgency: urgency,
      );

      // Refresh consultation history to include the new request
      await getConsultationHistory();
    });
  }

  Future<void> getConsultationHistory() async {
    await handleAsyncOperation(() async {
      final consultations = await patientApi.getConsultationHistory();

      updateState(state.copyWith(consultations: consultations));
    });
  }

  Future<void> getPatientProfile() async {
    await handleAsyncOperation(() async {
      final response = await patientApi.getPatientProfile();

      updateState(state.copyWith(profile: response.profile));
    });
  }

  Future<void> updatePatientProfile(Map<String, dynamic> profileData) async {
    await handleAsyncOperation(() async {
      await patientApi.updatePatientProfile(profileData);

      // Refresh the profile data
      await getPatientProfile();
    });
  }

  Future<void> getMedicalRecords() async {
    await handleAsyncOperation(() async {
      final medicalRecords = await patientApi.getMedicalRecords();

      updateState(state.copyWith(medicalRecords: medicalRecords));
    });
  }

  Future<void> uploadMedicalRecord({
    required String title,
    required String description,
    required String fileUrl,
    String? doctorName,
    String? hospital,
    DateTime? date,
  }) async {
    await handleAsyncOperation(() async {
      final newRecord = await patientApi.uploadMedicalRecord(
        title: title,
        description: description,
        fileUrl: fileUrl,
        doctorName: doctorName,
        hospital: hospital,
        date: date,
      );

      // Add the new record to the existing list
      final updatedRecords = [...state.medicalRecords, newRecord];
      updateState(state.copyWith(medicalRecords: updatedRecords));
    });
  }

  Future<void> addHealthMetric({
    required String type,
    required double value,
    required String unit,
    String? notes,
  }) async {
    await handleAsyncOperation(() async {
      // Create a new health metric (this would typically be done via API)
      final newMetric = HealthMetricsModel(
        id: DateTime.now().millisecondsSinceEpoch,
        patientId: 0, // This would come from the current user
        type: type,
        value: value,
        unit: unit,
        measuredAt: DateTime.now().toIso8601String(),
        notes: notes,
      );

      final updatedMetrics = [...state.healthMetrics, newMetric];
      updateState(state.copyWith(healthMetrics: updatedMetrics));
    });
  }

  Future<void> updateLifestyleData(Map<String, dynamic> lifestyleData) async {
    final lifestyleDataModel = LifestyleDataModel.fromJson(lifestyleData);
    updateState(state.copyWith(lifestyleData: lifestyleDataModel));
  }

  void clearHealthData() {
    updateState(PatientState.initial());
  }

  // Getters
  LifestyleDataModel? get lifestyleData => state.lifestyleData;
  List<HealthPredictionModel> get healthPredictions => state.healthPredictions;
  List<ConsultationModel> get consultations => state.consultations;
  List<MedicalRecordModel> get medicalRecords => state.medicalRecords;
  List<HealthMetricsModel> get healthMetrics => state.healthMetrics;
  HealthSummaryModel? get healthSummary => state.healthSummary;
  PatientProfileModel? get profile => state.profile;

  // Helper getters for dashboard
  List<HealthPredictionModel> get highRiskPredictions =>
      healthPredictions.where((p) => p.riskLevel == 'high').toList();

  List<HealthPredictionModel> get moderateRiskPredictions =>
      healthPredictions.where((p) => p.riskLevel == 'moderate').toList();

  List<ConsultationModel> get pendingConsultations =>
      consultations.where((c) => c.status == 'pending').toList();

  List<ConsultationModel> get completedConsultations =>
      consultations.where((c) => c.status == 'completed').toList();

  double? get latestWeight =>
      healthMetrics.where((m) => m.type == 'weight').isNotEmpty
      ? healthMetrics.where((m) => m.type == 'weight').last.value
      : null;

  double? get latestBloodPressure =>
      healthMetrics.where((m) => m.type == 'blood_pressure').isNotEmpty
      ? healthMetrics.where((m) => m.type == 'blood_pressure').last.value
      : null;
}
