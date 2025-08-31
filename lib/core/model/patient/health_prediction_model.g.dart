// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_prediction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthPredictionModel _$HealthPredictionModelFromJson(
  Map<String, dynamic> json,
) => HealthPredictionModel(
  id: (json['id'] as num).toInt(),
  riskCategory: json['risk_category'] as String,
  riskScore: (json['risk_score'] as num).toDouble(),
  riskLevel: json['risk_level'] as String,
  description: json['description'] as String,
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$HealthPredictionModelToJson(
  HealthPredictionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'risk_category': instance.riskCategory,
  'risk_score': instance.riskScore,
  'risk_level': instance.riskLevel,
  'description': instance.description,
  'recommendations': instance.recommendations,
  'created_at': instance.createdAt,
};

HealthPredictionResponse _$HealthPredictionResponseFromJson(
  Map<String, dynamic> json,
) => HealthPredictionResponse(
  predictions: (json['predictions'] as List<dynamic>)
      .map((e) => HealthPredictionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$HealthPredictionResponseToJson(
  HealthPredictionResponse instance,
) => <String, dynamic>{'predictions': instance.predictions};

HealthMetricsModel _$HealthMetricsModelFromJson(Map<String, dynamic> json) =>
    HealthMetricsModel(
      id: (json['id'] as num).toInt(),
      patientId: (json['patient_id'] as num).toInt(),
      type: json['type'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String,
      measuredAt: json['measured_at'] as String,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$HealthMetricsModelToJson(HealthMetricsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'patient_id': instance.patientId,
      'type': instance.type,
      'value': instance.value,
      'unit': instance.unit,
      'measured_at': instance.measuredAt,
      'notes': instance.notes,
    };

HealthTrendModel _$HealthTrendModelFromJson(Map<String, dynamic> json) =>
    HealthTrendModel(
      metric: json['metric'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => HealthMetricsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      average: (json['average'] as num).toDouble(),
      trend: json['trend'] as String,
      trendPercentage: (json['trend_percentage'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$HealthTrendModelToJson(HealthTrendModel instance) =>
    <String, dynamic>{
      'metric': instance.metric,
      'data': instance.data,
      'average': instance.average,
      'trend': instance.trend,
      'trend_percentage': instance.trendPercentage,
    };

HealthSummaryModel _$HealthSummaryModelFromJson(Map<String, dynamic> json) =>
    HealthSummaryModel(
      overallHealthScore: (json['overall_health_score'] as num).toDouble(),
      riskFactors: (json['risk_factors'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      improvementAreas: (json['improvement_areas'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      healthTrends: (json['health_trends'] as List<dynamic>)
          .map((e) => HealthTrendModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCheckupDate: json['next_checkup_date'] as String?,
    );

Map<String, dynamic> _$HealthSummaryModelToJson(HealthSummaryModel instance) =>
    <String, dynamic>{
      'overall_health_score': instance.overallHealthScore,
      'risk_factors': instance.riskFactors,
      'improvement_areas': instance.improvementAreas,
      'health_trends': instance.healthTrends,
      'next_checkup_date': instance.nextCheckupDate,
    };
