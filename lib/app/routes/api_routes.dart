abstract class ApiRoutes {
  static const String baseUrl = "https://api.bibektimilsina.tech";

  // Auth routes
  static const String login = "/auth/login";
  static const String register = "/auth/register";
  static const String verifyDoctor = "/auth/verify-doctor";

  // Doctor routes
  static const String doctorsRecommend = "/doctors/recommend";
  static const String doctorsSearch = "/doctors/search";
  static const String doctorsTopRated = "/doctors/top-rated";
  static const String doctorsByCondition = "/doctors/by-condition";
  static const String rateDoctor = "/doctors/rate";
  static const String doctorRequests = "/doctor/requests";
  static const String acceptRequest = "/doctor/accept-request";
  static const String rejectRequest = "/doctor/reject-request";
  static const String doctorPatient = "/doctor/patient";

  // Patient routes
  static const String patientData = "/patient/data";
  static const String patientPredictions = "/patient/predictions";
  static const String consultationRequest = "/patient/consultation-request";

  // AI routes
  static const String aiPredictHealthRisk = "/ai/predict-health-risk";

  // Chat routes
  static const String chatSend = "/chat/send";
  static const String chatHistory = "/chat/history";
  static String chatWebSocket(String consultationId) =>
      "/ws/chat/$consultationId";
}
