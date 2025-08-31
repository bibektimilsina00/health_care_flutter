import 'package:flutter/foundation.dart';
import 'package:health_care/app/enum/status.dart';
import 'package:health_care/core/apis/ai_api.dart';

import 'package:health_care/core/notifiers/base_notifier.dart';
import 'package:health_care/core/model/ai/health_risk_prediction_model.dart';
import 'ai_state.dart';

class AiNotifier extends BaseNotifier<AiState> {
  final AiApi aiApi;

  AiNotifier({required this.aiApi}) : super(AiState.initial());

  Future<void> loadHealthPredictions({
    Map<String, dynamic>? patientData,
  }) async {
    await handleAsyncOperation(() async {
      // Load both risk predictions and recommendations
      await predictHealthRisk(lifestyleData: patientData ?? {});
      await getHealthRecommendations(patientData: patientData ?? {});
    });
  }

  Future<void> predictHealthRisk({
    required Map<String, dynamic> lifestyleData,
  }) async {
    await handleAsyncOperation(() async {
      final response = await aiApi.predictHealthRisk(
        lifestyleData: lifestyleData,
      );

      updateState(state.copyWith(riskPredictions: response.predictions));
    });
  }

  Future<void> getHealthRecommendations({
    required Map<String, dynamic> patientData,
  }) async {
    await handleAsyncOperation(() async {
      final recommendations = await aiApi.getHealthRecommendations(
        patientData: patientData,
      );

      updateState(state.copyWith(recommendations: recommendations));
    });
  }

  Future<void> analyzeHealthTrends({
    required int patientId,
    required String timeRange,
  }) async {
    await handleAsyncOperation(() async {
      final riskAnalysis = await aiApi.analyzeHealthTrends(
        patientId: patientId,
        timeRange: timeRange,
      );

      updateState(state.copyWith(riskAnalysis: riskAnalysis));
    });
  }

  Future<void> getPreventiveTips({required List<String> riskFactors}) async {
    await handleAsyncOperation(() async {
      final tips = await aiApi.getPreventiveTips(riskFactors: riskFactors);

      updateState(state.copyWith(preventiveTips: tips));
    });
  }

  void clearPredictions() {
    updateState(state.copyWith(riskPredictions: []));
  }

  void clearRecommendations() {
    updateState(state.copyWith(recommendations: []));
  }

  void clearPreventiveTips() {
    updateState(state.copyWith(preventiveTips: []));
  }

  // Getters
  List<HealthRiskPredictionModel> get riskPredictions => state.riskPredictions;
  List<HealthRecommendation> get recommendations => state.recommendations;
  List<PreventiveTip> get preventiveTips => state.preventiveTips;
  RiskAnalysisResponse? get riskAnalysis => state.riskAnalysis;

  // Helper getters
  List<HealthRiskPredictionModel> get highRiskPredictions =>
      riskPredictions.where((p) => p.riskLevel == 'high').toList();

  List<HealthRiskPredictionModel> get moderateRiskPredictions =>
      riskPredictions.where((p) => p.riskLevel == 'moderate').toList();

  List<HealthRiskPredictionModel> get lowRiskPredictions =>
      riskPredictions.where((p) => p.riskLevel == 'low').toList();

  List<HealthRecommendation> get highPriorityRecommendations =>
      recommendations.where((r) => r.priority == 'high').toList();

  List<PreventiveTip> get easyTips =>
      preventiveTips.where((t) => t.difficultyLevel == 'easy').toList();

  double get averageRiskScore {
    if (riskPredictions.isEmpty) return 0.0;
    final totalScore = riskPredictions
        .map((p) => p.riskScore)
        .reduce((a, b) => a + b);
    return totalScore / riskPredictions.length;
  }

  String get overallRiskLevel {
    final avgScore = averageRiskScore;
    if (avgScore >= 0.7) return 'high';
    if (avgScore >= 0.4) return 'moderate';
    return 'low';
  }
}
