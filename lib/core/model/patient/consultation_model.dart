import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'consultation_model.g.dart';

@JsonSerializable()
class ConsultationModel extends Equatable {
  final int id;
  
  @JsonKey(name: 'patient_id')
  final int patientId;
  
  @JsonKey(name: 'doctor_id')
  final int doctorId;
  
  final String subject;
  final String description;
  final String urgency;
  final String status; // 'pending', 'accepted', 'rejected', 'completed'
  
  @JsonKey(name: 'created_at')
  final String createdAt;
  
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  
  @JsonKey(name: 'doctor_name')
  final String? doctorName;
  
  @JsonKey(name: 'patient_name')
  final String? patientName;
  
  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;
  
  final String? feedback;
  final String? diagnosis;
  final List<String>? prescriptions;

  const ConsultationModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.subject,
    required this.description,
    required this.urgency,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.doctorName,
    this.patientName,
    this.scheduledAt,
    this.feedback,
    this.diagnosis,
    this.prescriptions,
  });

  factory ConsultationModel.fromJson(Map<String, dynamic> json) =>
      _$ConsultationModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConsultationModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        patientId,
        doctorId,
        subject,
        description,
        urgency,
        status,
        createdAt,
        updatedAt,
        doctorName,
        patientName,
        scheduledAt,
        feedback,
        diagnosis,
        prescriptions,
      ];
}

@JsonSerializable()
class ConsultationResponse extends Equatable {
  final bool success;
  final String message;
  final ConsultationData data;

  const ConsultationResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ConsultationResponse.fromJson(Map<String, dynamic> json) =>
      _$ConsultationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConsultationResponseToJson(this);

  @override
  List<Object?> get props => [success, message, data];
}

@JsonSerializable()
class ConsultationData extends Equatable {
  final int id;
  final String status;
  
  @JsonKey(name: 'doctor_id')
  final int doctorId;
  
  final String subject;

  const ConsultationData({
    required this.id,
    required this.status,
    required this.doctorId,
    required this.subject,
  });

  factory ConsultationData.fromJson(Map<String, dynamic> json) =>
      _$ConsultationDataFromJson(json);

  Map<String, dynamic> toJson() => _$ConsultationDataToJson(this);

  @override
  List<Object?> get props => [id, status, doctorId, subject];
}

@JsonSerializable()
class ConsultationHistoryResponse extends Equatable {
  final List<ConsultationModel> consultations;
  
  @JsonKey(name: 'total_count')
  final int totalCount;

  const ConsultationHistoryResponse({
    required this.consultations,
    required this.totalCount,
  });

  factory ConsultationHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$ConsultationHistoryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConsultationHistoryResponseToJson(this);

  @override
  List<Object?> get props => [consultations, totalCount];
}
