// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consultation_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsultationRequestModel _$ConsultationRequestModelFromJson(
  Map<String, dynamic> json,
) => ConsultationRequestModel(
  id: (json['id'] as num).toInt(),
  patientId: (json['patient_id'] as num).toInt(),
  subject: json['subject'] as String,
  description: json['description'] as String,
  urgency: json['urgency'] as String,
  status: json['status'] as String,
  createdAt: json['created_at'] as String,
  patientName: json['patient_name'] as String?,
);

Map<String, dynamic> _$ConsultationRequestModelToJson(
  ConsultationRequestModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'patient_id': instance.patientId,
  'subject': instance.subject,
  'description': instance.description,
  'urgency': instance.urgency,
  'status': instance.status,
  'created_at': instance.createdAt,
  'patient_name': instance.patientName,
};

ConsultationRequestsResponse _$ConsultationRequestsResponseFromJson(
  Map<String, dynamic> json,
) => ConsultationRequestsResponse(
  requests: (json['requests'] as List<dynamic>)
      .map((e) => ConsultationRequestModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ConsultationRequestsResponseToJson(
  ConsultationRequestsResponse instance,
) => <String, dynamic>{'requests': instance.requests};

PatientRecordModel _$PatientRecordModelFromJson(Map<String, dynamic> json) =>
    PatientRecordModel(
      id: (json['id'] as num).toInt(),
      condition: json['condition'] as String,
      diagnosisDate: json['diagnosis_date'] as String,
      treatment: json['treatment'] as String,
      notes: json['notes'] as String,
    );

Map<String, dynamic> _$PatientRecordModelToJson(PatientRecordModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'condition': instance.condition,
      'diagnosis_date': instance.diagnosisDate,
      'treatment': instance.treatment,
      'notes': instance.notes,
    };

PatientRecordsResponse _$PatientRecordsResponseFromJson(
  Map<String, dynamic> json,
) => PatientRecordsResponse(
  patientRecords: (json['patient_records'] as List<dynamic>)
      .map((e) => PatientRecordModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PatientRecordsResponseToJson(
  PatientRecordsResponse instance,
) => <String, dynamic>{'patient_records': instance.patientRecords};
