import 'package:json_annotation/json_annotation.dart';

enum AppThemeMode {
  light,
  dark,
  system;

  String toJson() => name;
  static AppThemeMode fromJson(String json) => values.byName(json);
}

@JsonEnum(valueField: 'backendValue')
enum CurrentAttendanceStatus {
  none('None', 'NONE'),
  notCheckedIn('Not Checked In', 'NOT_CHECKED_IN'),
  checkedIn('Checked In', 'CHECKED_IN'),
  checkedOut('Checked Out', 'CHECKED_OUT'),
  onBreak('On Break', 'ON_BREAK'),
  pendingBreakOut("Pending Break Out", "PENDING_BREAK_OUT"),
  pendingBreakIn("Pending Break In", "PENDING_BREAK_IN"),
  pendingCheckIn("Pending Check In", "PENDING_CHECK_IN"),
  pendingCheckOut("Pending Check Out", "PENDING_CHECK_OUT"),
  shiftCompleted('Shift Completed', 'SHIFT_COMPLETED');

  final String displayName;
  final String backendValue;
  const CurrentAttendanceStatus(this.displayName, this.backendValue);

  String get display => displayName;
}
