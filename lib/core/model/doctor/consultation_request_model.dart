import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'consultation_request_model.g.dart';

@JsonSerializable()
class ConsultationRequestModel extends Equatable {
  final int id;
  
  @JsonKey(name: 'patient_id')
  final int patientId;
  
  final String subject;
  final String description;
  final String urgency;
  final String status;
  
  @JsonKey(name: 'created_at')
  final String createdAt;
  
  @JsonKey(name: 'patient_name')
  final String? patientName;

  const ConsultationRequestModel({
    required this.id,
    required this.patientId,
    required this.subject,
    required this.description,
    required this.urgency,
    required this.status,
    required this.createdAt,
    this.patientName,
  });

  factory ConsultationRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ConsultationRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$ConsultationRequestModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        patientId,
        subject,
        description,
        urgency,
        status,
        createdAt,
        patientName,
      ];
}

@JsonSerializable()
class ConsultationRequestsResponse extends Equatable {
  final List<ConsultationRequestModel> requests;

  const ConsultationRequestsResponse({
    required this.requests,
  });

  factory ConsultationRequestsResponse.fromJson(Map<String, dynamic> json) =>
      _$ConsultationRequestsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ConsultationRequestsResponseToJson(this);

  @override
  List<Object?> get props => [requests];
}

@JsonSerializable()
class PatientRecordModel extends Equatable {
  final int id;
  final String condition;
  
  @JsonKey(name: 'diagnosis_date')
  final String diagnosisDate;
  
  final String treatment;
  final String notes;

  const PatientRecordModel({
    required this.id,
    required this.condition,
    required this.diagnosisDate,
    required this.treatment,
    required this.notes,
  });

  factory PatientRecordModel.fromJson(Map<String, dynamic> json) =>
      _$PatientRecordModelFromJson(json);

  Map<String, dynamic> toJson() => _$PatientRecordModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        condition,
        diagnosisDate,
        treatment,
        notes,
      ];
}

@JsonSerializable()
class PatientRecordsResponse extends Equatable {
  @JsonKey(name: 'patient_records')
  final List<PatientRecordModel> patientRecords;

  const PatientRecordsResponse({
    required this.patientRecords,
  });

  factory PatientRecordsResponse.fromJson(Map<String, dynamic> json) =>
      _$PatientRecordsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PatientRecordsResponseToJson(this);

  @override
  List<Object?> get props => [patientRecords];
}
