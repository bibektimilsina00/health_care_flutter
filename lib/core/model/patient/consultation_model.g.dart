// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consultation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsultationModel _$ConsultationModelFromJson(Map<String, dynamic> json) =>
    ConsultationModel(
      id: (json['id'] as num).toInt(),
      patientId: (json['patient_id'] as num).toInt(),
      doctorId: (json['doctor_id'] as num).toInt(),
      subject: json['subject'] as String,
      description: json['description'] as String,
      urgency: json['urgency'] as String,
      status: json['status'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      doctorName: json['doctor_name'] as String?,
      patientName: json['patient_name'] as String?,
      scheduledAt: json['scheduled_at'] as String?,
      feedback: json['feedback'] as String?,
      diagnosis: json['diagnosis'] as String?,
      prescriptions: (json['prescriptions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ConsultationModelToJson(ConsultationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patient_id': instance.patientId,
      'doctor_id': instance.doctorId,
      'subject': instance.subject,
      'description': instance.description,
      'urgency': instance.urgency,
      'status': instance.status,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'doctor_name': instance.doctorName,
      'patient_name': instance.patientName,
      'scheduled_at': instance.scheduledAt,
      'feedback': instance.feedback,
      'diagnosis': instance.diagnosis,
      'prescriptions': instance.prescriptions,
    };

ConsultationResponse _$ConsultationResponseFromJson(
  Map<String, dynamic> json,
) => ConsultationResponse(
  success: json['success'] as bool,
  message: json['message'] as String,
  data: ConsultationData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConsultationResponseToJson(
  ConsultationResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

ConsultationData _$ConsultationDataFromJson(Map<String, dynamic> json) =>
    ConsultationData(
      id: (json['id'] as num).toInt(),
      status: json['status'] as String,
      doctorId: (json['doctor_id'] as num).toInt(),
      subject: json['subject'] as String,
    );

Map<String, dynamic> _$ConsultationDataToJson(ConsultationData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'doctor_id': instance.doctorId,
      'subject': instance.subject,
    };

ConsultationHistoryResponse _$ConsultationHistoryResponseFromJson(
  Map<String, dynamic> json,
) => ConsultationHistoryResponse(
  consultations: (json['consultations'] as List<dynamic>)
      .map((e) => ConsultationModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalCount: (json['total_count'] as num).toInt(),
);

Map<String, dynamic> _$ConsultationHistoryResponseToJson(
  ConsultationHistoryResponse instance,
) => <String, dynamic>{
  'consultations': instance.consultations,
  'total_count': instance.totalCount,
};
