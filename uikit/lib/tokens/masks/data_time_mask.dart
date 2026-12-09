// ignore_for_file: depend_on_referenced_packages

import 'package:intl/intl.dart';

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

  static String toDateTimeAsBr(String? dateTime) {
    if (dateTime == null || dateTime.trim().isEmpty) return '';
    try {
      final parsedDate = DateFormat('dd/MM/yyyy HH:mm').parse(dateTime.trim());
      final dia = parsedDate.day.toString().padLeft(2, '0');
      final mes = parsedDate.month.toString().padLeft(2, '0');
      final ano = parsedDate.year;
      final hora = parsedDate.hour.toString().padLeft(2, '0');
      final minuto = parsedDate.minute.toString().padLeft(2, '0');
      return '$dia/$mes/$ano às $hora:$minuto''h';
    } catch (_) {
      return '';
    }
  }
}
