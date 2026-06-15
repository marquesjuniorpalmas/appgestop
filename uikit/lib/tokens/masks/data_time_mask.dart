// ignore_for_file: depend_on_referenced_packages

class DataTimeMask {
  static String formatted(String dateTime) {
    return dateTime.replaceFirst(' ', 'h de ');
  }
}
