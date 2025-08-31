import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'patient_data_model.g.dart';

@JsonSerializable()
class LifestyleDataModel extends Equatable {
  final int age;
  final double weight;
  final double height;
  
  @JsonKey(name: 'exercise_frequency')
  final String exerciseFrequency;
  
  @JsonKey(name: 'smoking_status')
  final String smokingStatus;
  
  @JsonKey(name: 'alcohol_consumption')
  final String alcoholConsumption;
  
  @JsonKey(name: 'diet_type')
  final String dietType;
  
  @JsonKey(name: 'sleep_hours')
  final double sleepHours;
  
  @JsonKey(name: 'stress_level')
  final String stressLevel;
  
  @JsonKey(name: 'chronic_conditions')
  final List<String> chronicConditions;
  
  @JsonKey(name: 'current_medications')
  final List<String> currentMedications;
  
  @JsonKey(name: 'family_history')
  final List<String> familyHistory;
  
  @JsonKey(name: 'blood_pressure_systolic')
  final int? bloodPressureSystolic;
  
  @JsonKey(name: 'blood_pressure_diastolic')
  final int? bloodPressureDiastolic;
  
  @JsonKey(name: 'heart_rate')
  final int? heartRate;
  
  @JsonKey(name: 'blood_glucose')
  final double? bloodGlucose;
  
  @JsonKey(name: 'cholesterol_total')
  final double? cholesterolTotal;
  
  final double? bmi;

  const LifestyleDataModel({
    required this.age,
    required this.weight,
    required this.height,
    required this.exerciseFrequency,
    required this.smokingStatus,
    required this.alcoholConsumption,
    required this.dietType,
    required this.sleepHours,
    required this.stressLevel,
    required this.chronicConditions,
    required this.currentMedications,
    required this.familyHistory,
    this.bloodPressureSystolic,
    this.bloodPressureDiastolic,
    this.heartRate,
    this.bloodGlucose,
    this.cholesterolTotal,
    this.bmi,
  });

  factory LifestyleDataModel.fromJson(Map<String, dynamic> json) =>
      _$LifestyleDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$LifestyleDataModelToJson(this);

  @override
  List<Object?> get props => [
        age,
        weight,
        height,
        exerciseFrequency,
        smokingStatus,
        alcoholConsumption,
        dietType,
        sleepHours,
        stressLevel,
        chronicConditions,
        currentMedications,
        familyHistory,
        bloodPressureSystolic,
        bloodPressureDiastolic,
        heartRate,
        bloodGlucose,
        cholesterolTotal,
        bmi,
      ];
}

@JsonSerializable()
class MedicalHistoryModel extends Equatable {
  final String condition;
  
  @JsonKey(name: 'diagnosis_date')
  final String diagnosisDate;
  
  final String treatment;
  
  @JsonKey(name: 'doctor_name')
  final String doctorName;
  
  final String hospital;
  final String notes;

  const MedicalHistoryModel({
    required this.condition,
    required this.diagnosisDate,
    required this.treatment,
    required this.doctorName,
    required this.hospital,
    required this.notes,
  });

  factory MedicalHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$MedicalHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$MedicalHistoryModelToJson(this);

  @override
  List<Object?> get props => [
        condition,
        diagnosisDate,
        treatment,
        doctorName,
        hospital,
        notes,
      ];
}

@JsonSerializable()
class PatientDataResponse extends Equatable {
  final bool success;
  final String message;
  final PatientDataResponseData data;

  const PatientDataResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory PatientDataResponse.fromJson(Map<String, dynamic> json) =>
      _$PatientDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PatientDataResponseToJson(this);

  @override
  List<Object?> get props => [success, message, data];
}

@JsonSerializable()
class PatientDataResponseData extends Equatable {
  @JsonKey(name: 'lifestyle_data_id')
  final int lifestyleDataId;
  
  @JsonKey(name: 'medical_history_id')
  final int? medicalHistoryId;

  const PatientDataResponseData({
    required this.lifestyleDataId,
    this.medicalHistoryId,
  });

  factory PatientDataResponseData.fromJson(Map<String, dynamic> json) =>
      _$PatientDataResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$PatientDataResponseDataToJson(this);

  @override
  List<Object?> get props => [lifestyleDataId, medicalHistoryId];
}

@JsonSerializable()
class MedicalRecordModel extends Equatable {
  final int id;
  final String title;
  final String description;
  
  @JsonKey(name: 'file_url')
  final String fileUrl;
  
  @JsonKey(name: 'doctor_name')
  final String? doctorName;
  
  final String? hospital;
  final String? date;
  
  @JsonKey(name: 'created_at')
  final String createdAt;

  const MedicalRecordModel({
    required this.id,
    required this.title,
    required this.description,
    required this.fileUrl,
    this.doctorName,
    this.hospital,
    this.date,
    required this.createdAt,
  });

  factory MedicalRecordModel.fromJson(Map<String, dynamic> json) =>
      _$MedicalRecordModelFromJson(json);

  Map<String, dynamic> toJson() => _$MedicalRecordModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        fileUrl,
        doctorName,
        hospital,
        date,
        createdAt,
      ];
}

@JsonSerializable()
class PatientProfileResponse extends Equatable {
  final PatientProfileModel profile;

  const PatientProfileResponse({
    required this.profile,
  });

  factory PatientProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$PatientProfileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PatientProfileResponseToJson(this);

  @override
  List<Object?> get props => [profile];
}

@JsonSerializable()
class PatientProfileModel extends Equatable {
  final int id;
  final String email;
  
  @JsonKey(name: 'full_name')
  final String fullName;
  
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  
  @JsonKey(name: 'date_of_birth')
  final String? dateOfBirth;
  
  final String? gender;
  
  @JsonKey(name: 'profile_picture')
  final String? profilePicture;
  
  final String? address;
  
  @JsonKey(name: 'emergency_contact')
  final String? emergencyContact;

  const PatientProfileModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.phoneNumber,
    this.dateOfBirth,
    this.gender,
    this.profilePicture,
    this.address,
    this.emergencyContact,
  });

  factory PatientProfileModel.fromJson(Map<String, dynamic> json) =>
      _$PatientProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$PatientProfileModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        email,
        fullName,
        phoneNumber,
        dateOfBirth,
        gender,
        profilePicture,
        address,
        emergencyContact,
      ];
}
