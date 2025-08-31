import 'package:health_care/app/routes/api_routes.dart';
import 'package:health_care/core/model/ai/health_risk_prediction_model.dart';
import 'base_api.dart';

class AiApi extends BaseApi {
  AiApi(super.apiClient);

  Future<HealthRiskPredictionResponse> predictHealthRisk({
    required Map<String, dynamic> lifestyleData,
  }) async {
    return handleApiCall(
      () async {
        final response = await apiClient.post(
          ApiRoutes.aiPredictHealthRisk,
          data: {'lifestyle_data': lifestyleData},
        );
        return HealthRiskPredictionResponse.fromJson(response.data);
      },
      errorMessage: 'Failed to predict health risk',
    );
  }

  Future<List<HealthRecommendation>> getHealthRecommendations({
    required Map<String, dynamic> patientData,
  }) async {
    return handleApiCall(
      () async {
        final response = await apiClient.post(
          '/ai/recommendations',
          data: patientData,
        );
        final data = response.data['recommendations'] as List;
        return data.map((item) => HealthRecommendation.fromJson(item)).toList();
      },
      errorMessage: 'Failed to get health recommendations',
    );
  }

  Future<RiskAnalysisResponse> analyzeHealthTrends({
    required int patientId,
    required String timeRange, // 'week', 'month', 'year'
  }) async {
    return handleApiCall(
      () async {
        final response = await apiClient.get(
          '/ai/health-trends',
          queryParameters: {
            'patient_id': patientId,
            'time_range': timeRange,
          },
        );
        return RiskAnalysisResponse.fromJson(response.data);
      },
      errorMessage: 'Failed to analyze health trends',
    );
  }

  Future<List<PreventiveTip>> getPreventiveTips({
    required List<String> riskFactors,
  }) async {
    return handleApiCall(
      () async {
        final response = await apiClient.post(
          '/ai/preventive-tips',
          data: {'risk_factors': riskFactors},
        );
        final data = response.data['tips'] as List;
        return data.map((item) => PreventiveTip.fromJson(item)).toList();
      },
      errorMessage: 'Failed to get preventive tips',
    );
  }
}
