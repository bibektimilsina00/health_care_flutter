extension DateTimeFormatter on DateTime {
  /// Returns: "2024-12-16  05:42 PM"
  String toYearMonthDayHourMinuteAmPm() {
    final h12 = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final period = hour >= 12 ? 'PM' : 'AM';
    final mStr = minute.toString().padLeft(2, '0');
    return '${year.toString().padLeft(4, '0')}-'
        '${month.toString().padLeft(2, '0')}-'
        '${day.toString().padLeft(2, '0')}  '
        '${h12.toString().padLeft(2, '0')}:$mStr $period';
  }
}
