// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LifestyleDataModel _$LifestyleDataModelFromJson(Map<String, dynamic> json) =>
    LifestyleDataModel(
      age: (json['age'] as num).toInt(),
      weight: (json['weight'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      exerciseFrequency: json['exercise_frequency'] as String,
      smokingStatus: json['smoking_status'] as String,
      alcoholConsumption: json['alcohol_consumption'] as String,
      dietType: json['diet_type'] as String,
      sleepHours: (json['sleep_hours'] as num).toDouble(),
      stressLevel: json['stress_level'] as String,
      chronicConditions: (json['chronic_conditions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      currentMedications: (json['current_medications'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      familyHistory: (json['family_history'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      bloodPressureSystolic: (json['blood_pressure_systolic'] as num?)?.toInt(),
      bloodPressureDiastolic: (json['blood_pressure_diastolic'] as num?)
          ?.toInt(),
      heartRate: (json['heart_rate'] as num?)?.toInt(),
      bloodGlucose: (json['blood_glucose'] as num?)?.toDouble(),
      cholesterolTotal: (json['cholesterol_total'] as num?)?.toDouble(),
      bmi: (json['bmi'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LifestyleDataModelToJson(LifestyleDataModel instance) =>
    <String, dynamic>{
      'age': instance.age,
      'weight': instance.weight,
      'height': instance.height,
      'exercise_frequency': instance.exerciseFrequency,
      'smoking_status': instance.smokingStatus,
      'alcohol_consumption': instance.alcoholConsumption,
      'diet_type': instance.dietType,
      'sleep_hours': instance.sleepHours,
      'stress_level': instance.stressLevel,
      'chronic_conditions': instance.chronicConditions,
      'current_medications': instance.currentMedications,
      'family_history': instance.familyHistory,
      'blood_pressure_systolic': instance.bloodPressureSystolic,
      'blood_pressure_diastolic': instance.bloodPressureDiastolic,
      'heart_rate': instance.heartRate,
      'blood_glucose': instance.bloodGlucose,
      'cholesterol_total': instance.cholesterolTotal,
      'bmi': instance.bmi,
    };

MedicalHistoryModel _$MedicalHistoryModelFromJson(Map<String, dynamic> json) =>
    MedicalHistoryModel(
      condition: json['condition'] as String,
      diagnosisDate: json['diagnosis_date'] as String,
      treatment: json['treatment'] as String,
      doctorName: json['doctor_name'] as String,
      hospital: json['hospital'] as String,
      notes: json['notes'] as String,
    );

Map<String, dynamic> _$MedicalHistoryModelToJson(
  MedicalHistoryModel instance,
) => <String, dynamic>{
  'condition': instance.condition,
  'diagnosis_date': instance.diagnosisDate,
  'treatment': instance.treatment,
  'doctor_name': instance.doctorName,
  'hospital': instance.hospital,
  'notes': instance.notes,
};

PatientDataResponse _$PatientDataResponseFromJson(Map<String, dynamic> json) =>
    PatientDataResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: PatientDataResponseData.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PatientDataResponseToJson(
  PatientDataResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

PatientDataResponseData _$PatientDataResponseDataFromJson(
  Map<String, dynamic> json,
) => PatientDataResponseData(
  lifestyleDataId: (json['lifestyle_data_id'] as num).toInt(),
  medicalHistoryId: (json['medical_history_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$PatientDataResponseDataToJson(
  PatientDataResponseData instance,
) => <String, dynamic>{
  'lifestyle_data_id': instance.lifestyleDataId,
  'medical_history_id': instance.medicalHistoryId,
};

MedicalRecordModel _$MedicalRecordModelFromJson(Map<String, dynamic> json) =>
    MedicalRecordModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      fileUrl: json['file_url'] as String,
      doctorName: json['doctor_name'] as String?,
      hospital: json['hospital'] as String?,
      date: json['date'] as String?,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$MedicalRecordModelToJson(MedicalRecordModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'file_url': instance.fileUrl,
      'doctor_name': instance.doctorName,
      'hospital': instance.hospital,
      'date': instance.date,
      'created_at': instance.createdAt,
    };

PatientProfileResponse _$PatientProfileResponseFromJson(
  Map<String, dynamic> json,
) => PatientProfileResponse(
  profile: PatientProfileModel.fromJson(
    json['profile'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PatientProfileResponseToJson(
  PatientProfileResponse instance,
) => <String, dynamic>{'profile': instance.profile};

PatientProfileModel _$PatientProfileModelFromJson(Map<String, dynamic> json) =>
    PatientProfileModel(
      id: (json['id'] as num).toInt(),
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      phoneNumber: json['phone_number'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      gender: json['gender'] as String?,
      profilePicture: json['profile_picture'] as String?,
      address: json['address'] as String?,
      emergencyContact: json['emergency_contact'] as String?,
    );

Map<String, dynamic> _$PatientProfileModelToJson(
  PatientProfileModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'full_name': instance.fullName,
  'phone_number': instance.phoneNumber,
  'date_of_birth': instance.dateOfBirth,
  'gender': instance.gender,
  'profile_picture': instance.profilePicture,
  'address': instance.address,
  'emergency_contact': instance.emergencyContact,
};
