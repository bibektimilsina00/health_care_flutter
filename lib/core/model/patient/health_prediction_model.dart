import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'health_prediction_model.g.dart';

@JsonSerializable()
class HealthPredictionModel extends Equatable {
  final int id;
  
  @JsonKey(name: 'risk_category')
  final String riskCategory;
  
  @JsonKey(name: 'risk_score')
  final double riskScore;
  
  @JsonKey(name: 'risk_level')
  final String riskLevel;
  
  final String description;
  final List<String> recommendations;
  
  @JsonKey(name: 'created_at')
  final String createdAt;

  const HealthPredictionModel({
    required this.id,
    required this.riskCategory,
    required this.riskScore,
    required this.riskLevel,
    required this.description,
    required this.recommendations,
    required this.createdAt,
  });

  factory HealthPredictionModel.fromJson(Map<String, dynamic> json) =>
      _$HealthPredictionModelFromJson(json);

  Map<String, dynamic> toJson() => _$HealthPredictionModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        riskCategory,
        riskScore,
        riskLevel,
        description,
        recommendations,
        createdAt,
      ];
}

@JsonSerializable()
class HealthPredictionResponse extends Equatable {
  final List<HealthPredictionModel> predictions;

  const HealthPredictionResponse({
    required this.predictions,
  });

  factory HealthPredictionResponse.fromJson(Map<String, dynamic> json) =>
      _$HealthPredictionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HealthPredictionResponseToJson(this);

  @override
  List<Object?> get props => [predictions];
}

@JsonSerializable()
class HealthMetricsModel extends Equatable {
  final int id;
  
  @JsonKey(name: 'patient_id')
  final int patientId;
  
  final String type; // 'blood_pressure', 'weight', 'glucose', etc.
  final double value;
  final String unit;
  
  @JsonKey(name: 'measured_at')
  final String measuredAt;
  
  final String? notes;

  const HealthMetricsModel({
    required this.id,
    required this.patientId,
    required this.type,
    required this.value,
    required this.unit,
    required this.measuredAt,
    this.notes,
  });

  factory HealthMetricsModel.fromJson(Map<String, dynamic> json) =>
      _$HealthMetricsModelFromJson(json);

  Map<String, dynamic> toJson() => _$HealthMetricsModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        patientId,
        type,
        value,
        unit,
        measuredAt,
        notes,
      ];
}

@JsonSerializable()
class HealthTrendModel extends Equatable {
  final String metric;
  final List<HealthMetricsModel> data;
  final double average;
  final String trend; // 'improving', 'stable', 'declining'
  
  @JsonKey(name: 'trend_percentage')
  final double? trendPercentage;

  const HealthTrendModel({
    required this.metric,
    required this.data,
    required this.average,
    required this.trend,
    this.trendPercentage,
  });

  factory HealthTrendModel.fromJson(Map<String, dynamic> json) =>
      _$HealthTrendModelFromJson(json);

  Map<String, dynamic> toJson() => _$HealthTrendModelToJson(this);

  @override
  List<Object?> get props => [
        metric,
        data,
        average,
        trend,
        trendPercentage,
      ];
}

@JsonSerializable()
class HealthSummaryModel extends Equatable {
  @JsonKey(name: 'overall_health_score')
  final double overallHealthScore;
  
  @JsonKey(name: 'risk_factors')
  final List<String> riskFactors;
  
  @JsonKey(name: 'improvement_areas')
  final List<String> improvementAreas;
  
  @JsonKey(name: 'health_trends')
  final List<HealthTrendModel> healthTrends;
  
  @JsonKey(name: 'next_checkup_date')
  final String? nextCheckupDate;

  const HealthSummaryModel({
    required this.overallHealthScore,
    required this.riskFactors,
    required this.improvementAreas,
    required this.healthTrends,
    this.nextCheckupDate,
  });

  factory HealthSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$HealthSummaryModelFromJson(json);

  Map<String, dynamic> toJson() => _$HealthSummaryModelToJson(this);

  @override
  List<Object?> get props => [
        overallHealthScore,
        riskFactors,
        improvementAreas,
        healthTrends,
        nextCheckupDate,
      ];
}
