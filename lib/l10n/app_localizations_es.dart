// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s de espera';
  }

  @override
  String get addPrepDelay => '+ espera';

  @override
  String get overtimeShort => 'TE';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'descartar';

  @override
  String get save => 'guardar';

  @override
  String get clear => 'reiniciar';

  @override
  String get statsEmptyTitle => 'aún no hay sesiones';

  @override
  String get statsEmptyHint => 'puedes empezar tu primera sesión';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días de meditación',
      one: 'día de meditación',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minutos',
      one: 'minuto',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'últimos 30 días';

  @override
  String get notificationPreparing => 'Preparando…';

  @override
  String notificationRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Preparando · quedan $time';
  }

  @override
  String get notificationComplete => 'Sesión terminada';

  @override
  String get notificationPaused => 'En pausa';
}
