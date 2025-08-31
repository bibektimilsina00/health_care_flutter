abstract class AppConstant {
  static const String appName = "HealthCare App";
  static const String appVersion = "1.0.0";
  static const String appDescription = "AI-Powered Healthcare with Doctor Recommendations";
  
  // API Constants
  static const String baseUrl = "http://localhost:8000";
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  
  // Storage Keys
  static const String userTokenKey = "user_token";
  static const String userIdKey = "user_id";
  static const String userProfileKey = "user_profile";
  static const String themeKey = "theme_mode";
  static const String biometricEnabledKey = "biometric_enabled";
  static const String onboardingCompletedKey = "onboarding_completed";
  
  // Health Categories
  static const List<String> healthCategories = [
    'Cardiology',
    'Neurology',
    'Dermatology',
    'Pediatrics',
    'Orthopedics',
    'Gynecology',
    'Psychiatry',
    'Oncology',
    'Endocrinology',
    'Gastroenterology',
  ];
  
  // Risk Levels
  static const String lowRisk = 'low';
  static const String moderateRisk = 'moderate';
  static const String highRisk = 'high';
  
  // User Roles
  static const String patientRole = 'patient';
  static const String doctorRole = 'doctor';
  
  // Consultation Status
  static const String pendingStatus = 'pending';
  static const String acceptedStatus = 'accepted';
  static const String rejectedStatus = 'rejected';
  static const String completedStatus = 'completed';
  
  // Message Types
  static const String textMessage = 'text';
  static const String imageMessage = 'image';
  static const String fileMessage = 'file';
}
