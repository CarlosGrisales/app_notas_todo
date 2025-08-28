import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomColors {
  /// Color primario nivel 100 (naranja fuerte).
  static const Color primary100 = Color(0xFFFF5722);

  /// Color primario nivel 200 (amarillo claro, usado como color base del texto).
  static const Color primary200 = Color(0xFFfff3b0);

  /// Color primario nivel 300 (naranja suave).
  static const Color primary300 = Color(0xFFFf8a50);

  /// Color de acento principal (verde).
  static const Color accent100 = Color(0xFF4CAF50);

  /// Color de acento profundo (verde oscuro).
  static const Color accentDeep100 = Color(0xFF005100);

  /// Color de texto estándar (gris oscuro).
  static const Color text100 = Color(0xFF333333);

  /// Color claro para fondos.
  static const Color ligth = Color(0xFFFDE0DB);

  /// Color oscuro para temas oscuros o elementos destacados.
  static const Color dark = Color(0xFF101C2E);
}

/// Contiene los estilos de texto reutilizables en la aplicación.
/// Usa la fuente `GoogleFonts.cabin`.
class CustomTextStyles {
  /// Estilo base sobre el cual se construyen los demás estilos.
  static final _base = GoogleFonts.cabin(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: CustomColors.primary200,
  );

  /// Estilo para texto de descargo de responsabilidad o información pequeña.
  static final disclaimer = _base.copyWith(
    fontWeight: FontWeight.w300,
    fontSize: 12,
  );

  /// Estilo para texto pequeño con color negro.
  static final small = _base.copyWith(
    color: Colors.black,
    fontWeight: FontWeight.w300,
    fontSize: 16,
  );

  /// Estilo de texto mediano.
  static final medium = _base.copyWith(
    fontWeight: FontWeight.w500,
    fontSize: 18,
  );

  /// Estilo de texto grande.
  static final large = _base.copyWith(
    fontWeight: FontWeight.w600,
    fontSize: 18,
  );
}

/// Contiene estilos de títulos personalizados para la app.
/// Usa la fuente `GoogleFonts.capriola`.
class CustomTitleStyles {
  /// Estilo base de título.
  static final _base = GoogleFonts.capriola(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: CustomColors.text100,
  );

  /// Título pequeño.
  static final small = _base.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  /// Título grande y llamativo.
  static final large = _base.copyWith(
    color: CustomColors.primary200,
    fontSize: 32,
    fontWeight: FontWeight.w800,
  );
}

/// Extensión sobre `DateTime` que proporciona formatos de fecha personalizados
/// y mensajes de bienvenida según la hora del día.
extension CustomDateTime on DateTime {
  /// Fecha actual local, capturada al momento de carga de la app.
  static final DateTime _actualTime = DateTime.now().toLocal();

  /// Lista de nombres de los días de la semana en español.
  static final List<String> formatWeekdays = [
    'Lunes',
    'Martes',
    'Miércoles',
    'Jueves',
    'Viernes',
    'Sábado',
    'Domingo',
  ];

  /// Lista de abreviaturas de los meses en español.
  static final List<String> formattedMonth = [
    'Ene',
    'feb',
    'mar',
    'abr',
    'may',
    'jun',
    'jul',
    'ago',
    'sep',
    'oct',
    'nov',
    'dic',
  ];

  /// Devuelve la fecha actual en formato `dd/mm/yyyy`.
  static String get ddmmyyyy =>
      "${_actualTime.day}/${_actualTime.month}/${_actualTime.year}";

  /// Devuelve la fecha actual en formato `día de mes, año`.
  static String get dayMonthYear =>
      "${_actualTime.day} de ${formattedMonth[_actualTime.month - 1]}, ${_actualTime.year}";

  /// Devuelve el nombre del día actual en español.
  static String get weekday => formatWeekdays[_actualTime.weekday - 1];

  /// Devuelve un mensaje de bienvenida basado en la hora del día:
  /// - Buenos días: antes de las 12.
  /// - Buenas tardes: después de las 12.
  /// - Buenas noches: después de las 16.
  static String get wellcomeMessage {
    int hour = _actualTime.hour;
    if (hour > 16) {
      return 'Buenas noches';
    } else if (hour > 12) {
      return 'Buenas tardes';
    } else {
      return 'Buenos días';
    }
  }
}
