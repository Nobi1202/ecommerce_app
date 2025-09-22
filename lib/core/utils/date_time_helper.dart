class DateTimeHelper {
  ///"2000-01-13T00:00:00.000" -> "2000-01-13"
  static String formatDateTime(String dateTime) {
    return dateTime.split('T')[0];
  }
}
