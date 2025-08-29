abstract class ApiRoutes {
  static const String baseUrl = "https://attendance.itbridgenepal.com.np";
  static const String login = "/api/auth/login";
  static const String register = "/api/register";
  static const String logout = "/api/logout";

  static const String profile = "/api/staff/me";

  static const String dashboard = "/api/staff/dashboard-stats";
  static const String attendance = "/api/staff/attendance-action";
  static const String attendanceStatus = "/api/staff/attendance-status";
  static const String leave = "/api/staff/leave";

}
