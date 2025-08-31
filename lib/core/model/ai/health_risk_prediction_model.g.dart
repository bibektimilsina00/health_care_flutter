// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_risk_prediction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthRiskPredictionResponse _$HealthRiskPredictionResponseFromJson(
  Map<String, dynamic> json,
) => HealthRiskPredictionResponse(
  predictions: (json['predictions'] as List<dynamic>)
      .map((e) => HealthRiskPredictionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$HealthRiskPredictionResponseToJson(
  HealthRiskPredictionResponse instance,
) => <String, dynamic>{'predictions': instance.predictions};

HealthRiskPredictionModel _$HealthRiskPredictionModelFromJson(
  Map<String, dynamic> json,
) => HealthRiskPredictionModel(
  riskCategory: json['risk_category'] as String,
  riskScore: (json['risk_score'] as num).toDouble(),
  riskLevel: json['risk_level'] as String,
  confidence: (json['confidence'] as num).toDouble(),
  factors: (json['factors'] as List<dynamic>).map((e) => e as String).toList(),
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$HealthRiskPredictionModelToJson(
  HealthRiskPredictionModel instance,
) => <String, dynamic>{
  'risk_category': instance.riskCategory,
  'risk_score': instance.riskScore,
  'risk_level': instance.riskLevel,
  'confidence': instance.confidence,
  'factors': instance.factors,
  'recommendations': instance.recommendations,
};

HealthRecommendation _$HealthRecommendationFromJson(
  Map<String, dynamic> json,
) => HealthRecommendation(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  priority: json['priority'] as String,
  expectedImpact: json['expected_impact'] as String,
  icon: json['icon'] as String?,
  actionItems: (json['action_items'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$HealthRecommendationToJson(
  HealthRecommendation instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
  'priority': instance.priority,
  'expected_impact': instance.expectedImpact,
  'icon': instance.icon,
  'action_items': instance.actionItems,
};

RiskAnalysisResponse _$RiskAnalysisResponseFromJson(
  Map<String, dynamic> json,
) => RiskAnalysisResponse(
  overallRiskScore: (json['overall_risk_score'] as num).toDouble(),
  riskTrend: json['risk_trend'] as String,
  keyFactors: (json['key_factors'] as List<dynamic>)
      .map((e) => RiskFactor.fromJson(e as Map<String, dynamic>))
      .toList(),
  healthInsights: (json['health_insights'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  recommendedActions: (json['recommended_actions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$RiskAnalysisResponseToJson(
  RiskAnalysisResponse instance,
) => <String, dynamic>{
  'overall_risk_score': instance.overallRiskScore,
  'risk_trend': instance.riskTrend,
  'key_factors': instance.keyFactors,
  'health_insights': instance.healthInsights,
  'recommended_actions': instance.recommendedActions,
};

RiskFactor _$RiskFactorFromJson(Map<String, dynamic> json) => RiskFactor(
  name: json['name'] as String,
  impact: (json['impact'] as num).toDouble(),
  status: json['status'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$RiskFactorToJson(RiskFactor instance) =>
    <String, dynamic>{
      'name': instance.name,
      'impact': instance.impact,
      'status': instance.status,
      'description': instance.description,
    };

PreventiveTip _$PreventiveTipFromJson(Map<String, dynamic> json) =>
    PreventiveTip(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      category: json['category'] as String,
      difficultyLevel: json['difficulty_level'] as String,
      estimatedTime: json['estimated_time'] as String,
      benefits: (json['benefits'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$PreventiveTipToJson(PreventiveTip instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'category': instance.category,
      'difficulty_level': instance.difficultyLevel,
      'estimated_time': instance.estimatedTime,
      'benefits': instance.benefits,
      'imageUrl': instance.imageUrl,
    };
