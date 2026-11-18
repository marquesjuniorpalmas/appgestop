// ignore_for_file: depend_on_referenced_packages

class DataTimeMask {
  static String formatted(String dateTime) {
    return dateTime.replaceFirst(' ', 'h de ');
  }

    static String toOnlyDateBr(String? dateTime) {
    if (dateTime == null || dateTime.isEmpty) return '';

    try {
      final date = DateTime.parse(dateTime);
      return '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    } catch (_) {
      return '';
    }
  }

  static String toDateBr(String? dateTime) {
    if (dateTime == null || dateTime.isEmpty) return '';
    try {
      final parsedDate = DateTime.parse(dateTime);
      final dia = parsedDate.day.toString().padLeft(2, '0');
      final mes = parsedDate.month.toString().padLeft(2, '0');
      final ano = parsedDate.year;
      return '$dia/$mes/$ano';
    } catch (_) {
      return '';
    }
  }
}
