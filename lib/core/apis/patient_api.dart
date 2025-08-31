import 'package:health_care/app/routes/api_routes.dart';
import 'package:health_care/core/model/patient/patient_data_model.dart';
import 'package:health_care/core/model/patient/health_prediction_model.dart';
import 'package:health_care/core/model/patient/consultation_model.dart';
import 'base_api.dart';

class PatientApi extends BaseApi {
  PatientApi(super.apiClient);

  Future<PatientDataResponse> submitPatientData({
    required Map<String, dynamic> lifestyleData,
    Map<String, dynamic>? medicalHistory,
  }) async {
    return handleApiCall(
      () async {
        final data = {'lifestyle_data': lifestyleData};
        if (medicalHistory != null) {
          data['medical_history'] = medicalHistory;
        }

        final response = await apiClient.post(ApiRoutes.patientData, data: data);
        return PatientDataResponse.fromJson(response.data);
      },
      errorMessage: 'Failed to submit patient data',
    );
  }

  Future<HealthPredictionResponse> getHealthPredictions() async {
    return handleApiCall(
      () async {
        final response = await apiClient.get(ApiRoutes.patientPredictions);
        return HealthPredictionResponse.fromJson(response.data);
      },
      errorMessage: 'Failed to get health predictions',
    );
  }

  Future<ConsultationResponse> requestConsultation({
    required int doctorId,
    required String subject,
    required String description,
    String urgency = 'normal',
  }) async {
    return handleApiCall(
      () async {
        final data = {
          'doctor_id': doctorId,
          'subject': subject,
          'description': description,
          'urgency': urgency,
        };

        final response = await apiClient.post(ApiRoutes.consultationRequest, data: data);
        return ConsultationResponse.fromJson(response.data);
      },
      errorMessage: 'Failed to request consultation',
    );
  }

  Future<List<ConsultationModel>> getConsultationHistory() async {
    return handleApiCall(
      () async {
        final response = await apiClient.get('/patient/consultations');
        final data = response.data as List;
        return data.map((item) => ConsultationModel.fromJson(item)).toList();
      },
      errorMessage: 'Failed to get consultation history',
    );
  }

  Future<PatientProfileResponse> getPatientProfile() async {
    return handleApiCall(
      () async {
        final response = await apiClient.get('/patient/profile');
        return PatientProfileResponse.fromJson(response.data);
      },
      errorMessage: 'Failed to get patient profile',
    );
  }

  Future<void> updatePatientProfile(Map<String, dynamic> profileData) async {
    return handleApiCall(
      () async {
        await apiClient.put('/patient/profile', data: profileData);
      },
      errorMessage: 'Failed to update patient profile',
    );
  }

  Future<List<MedicalRecordModel>> getMedicalRecords() async {
    return handleApiCall(
      () async {
        final response = await apiClient.get('/patient/medical-records');
        final data = response.data as List;
        return data.map((item) => MedicalRecordModel.fromJson(item)).toList();
      },
      errorMessage: 'Failed to get medical records',
    );
  }

  Future<MedicalRecordModel> uploadMedicalRecord({
    required String title,
    required String description,
    required String fileUrl,
    String? doctorName,
    String? hospital,
    DateTime? date,
  }) async {
    return handleApiCall(
      () async {
        final data = {
          'title': title,
          'description': description,
          'file_url': fileUrl,
        };

        if (doctorName != null) data['doctor_name'] = doctorName;
        if (hospital != null) data['hospital'] = hospital;
        if (date != null) data['date'] = date.toIso8601String();

        final response = await apiClient.post('/patient/medical-records', data: data);
        return MedicalRecordModel.fromJson(response.data['data']);
      },
      errorMessage: 'Failed to upload medical record',
    );
  }
}
