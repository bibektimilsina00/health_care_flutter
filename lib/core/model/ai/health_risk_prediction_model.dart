import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'health_risk_prediction_model.g.dart';

@JsonSerializable()
class HealthRiskPredictionResponse extends Equatable {
  final List<HealthRiskPredictionModel> predictions;

  const HealthRiskPredictionResponse({
    required this.predictions,
  });

  factory HealthRiskPredictionResponse.fromJson(Map<String, dynamic> json) =>
      _$HealthRiskPredictionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HealthRiskPredictionResponseToJson(this);

  @override
  List<Object?> get props => [predictions];
}

@JsonSerializable()
class HealthRiskPredictionModel extends Equatable {
  @JsonKey(name: 'risk_category')
  final String riskCategory;
  
  @JsonKey(name: 'risk_score')
  final double riskScore;
  
  @JsonKey(name: 'risk_level')
  final String riskLevel;
  
  final double confidence;
  final List<String> factors;
  final List<String> recommendations;

  const HealthRiskPredictionModel({
    required this.riskCategory,
    required this.riskScore,
    required this.riskLevel,
    required this.confidence,
    required this.factors,
    required this.recommendations,
  });

  factory HealthRiskPredictionModel.fromJson(Map<String, dynamic> json) =>
      _$HealthRiskPredictionModelFromJson(json);

  Map<String, dynamic> toJson() => _$HealthRiskPredictionModelToJson(this);

  @override
  List<Object?> get props => [
        riskCategory,
        riskScore,
        riskLevel,
        confidence,
        factors,
        recommendations,
      ];
}

@JsonSerializable()
class HealthRecommendation extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category; // 'diet', 'exercise', 'lifestyle', 'medical'
  final String priority; // 'low', 'medium', 'high'
  
  @JsonKey(name: 'expected_impact')
  final String expectedImpact;
  
  final String? icon;
  
  @JsonKey(name: 'action_items')
  final List<String> actionItems;

  const HealthRecommendation({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.expectedImpact,
    this.icon,
    required this.actionItems,
  });

  factory HealthRecommendation.fromJson(Map<String, dynamic> json) =>
      _$HealthRecommendationFromJson(json);

  Map<String, dynamic> toJson() => _$HealthRecommendationToJson(this);

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        priority,
        expectedImpact,
        icon,
        actionItems,
      ];
}

@JsonSerializable()
class RiskAnalysisResponse extends Equatable {
  @JsonKey(name: 'overall_risk_score')
  final double overallRiskScore;
  
  @JsonKey(name: 'risk_trend')
  final String riskTrend; // 'improving', 'stable', 'deteriorating'
  
  @JsonKey(name: 'key_factors')
  final List<RiskFactor> keyFactors;
  
  @JsonKey(name: 'health_insights')
  final List<String> healthInsights;
  
  @JsonKey(name: 'recommended_actions')
  final List<String> recommendedActions;

  const RiskAnalysisResponse({
    required this.overallRiskScore,
    required this.riskTrend,
    required this.keyFactors,
    required this.healthInsights,
    required this.recommendedActions,
  });

  factory RiskAnalysisResponse.fromJson(Map<String, dynamic> json) =>
      _$RiskAnalysisResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RiskAnalysisResponseToJson(this);

  @override
  List<Object?> get props => [
        overallRiskScore,
        riskTrend,
        keyFactors,
        healthInsights,
        recommendedActions,
      ];
}

@JsonSerializable()
class RiskFactor extends Equatable {
  final String name;
  final double impact;
  final String status; // 'good', 'warning', 'critical'
  final String description;

  const RiskFactor({
    required this.name,
    required this.impact,
    required this.status,
    required this.description,
  });

  factory RiskFactor.fromJson(Map<String, dynamic> json) =>
      _$RiskFactorFromJson(json);

  Map<String, dynamic> toJson() => _$RiskFactorToJson(this);

  @override
  List<Object?> get props => [name, impact, status, description];
}

@JsonSerializable()
class PreventiveTip extends Equatable {
  final String id;
  final String title;
  final String content;
  final String category;
  
  @JsonKey(name: 'difficulty_level')
  final String difficultyLevel; // 'easy', 'medium', 'hard'
  
  @JsonKey(name: 'estimated_time')
  final String estimatedTime;
  
  final List<String> benefits;
  final String? imageUrl;

  const PreventiveTip({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.difficultyLevel,
    required this.estimatedTime,
    required this.benefits,
    this.imageUrl,
  });

  factory PreventiveTip.fromJson(Map<String, dynamic> json) =>
      _$PreventiveTipFromJson(json);

  Map<String, dynamic> toJson() => _$PreventiveTipToJson(this);

  @override
  List<Object?> get props => [
        id,
        title,
        content,
        category,
        difficultyLevel,
        estimatedTime,
        benefits,
        imageUrl,
      ];
}
