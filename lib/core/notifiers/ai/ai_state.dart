import 'package:health_care/core/notifiers/base_state.dart';
import 'package:health_care/core/model/ai/health_risk_prediction_model.dart';

class AiState extends BaseState {
  final List<HealthRiskPredictionModel> riskPredictions;
  final List<HealthRecommendation> recommendations;
  final List<PreventiveTip> preventiveTips;
  final RiskAnalysisResponse? riskAnalysis;

  const AiState({
    super.status,
    super.error,
    this.riskPredictions = const [],
    this.recommendations = const [],
    this.preventiveTips = const [],
    this.riskAnalysis,
  });

  factory AiState.initial() => const AiState();

  factory AiState.loading() => const AiState(status: Status.loading);

  factory AiState.error(String error) => AiState(
        status: Status.failure,
        error: error,
      );

  @override
  AiState copyWith({
    Status? status,
    String? error,
    List<HealthRiskPredictionModel>? riskPredictions,
    List<HealthRecommendation>? recommendations,
    List<PreventiveTip>? preventiveTips,
    RiskAnalysisResponse? riskAnalysis,
  }) {
    return AiState(
      status: status ?? this.status,
      error: error ?? this.error,
      riskPredictions: riskPredictions ?? this.riskPredictions,
      recommendations: recommendations ?? this.recommendations,
      preventiveTips: preventiveTips ?? this.preventiveTips,
      riskAnalysis: riskAnalysis ?? this.riskAnalysis,
    );
  }

  @override
  List<Object?> get props => [
        ...super.props,
        riskPredictions,
        recommendations,
        preventiveTips,
        riskAnalysis,
      ];
}
