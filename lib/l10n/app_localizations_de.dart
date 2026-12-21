// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s Startpause';
  }

  @override
  String get addPrepDelay => '+ Startpause';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'verwerfen';

  @override
  String get save => 'speichern';

  @override
  String get clear => 'zurücksetzen';

  @override
  String get statsEmptyTitle => 'noch keine Sitzungen';

  @override
  String get statsEmptyHint => 'deine erste Meditation starten';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meditationstage',
      one: 'Meditationstag',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minuten',
      one: 'Minute',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'letzte 30 Tage';

  @override
  String get notificationPreparing => 'Vorbereitung …';

  @override
  String notificationRemaining(String time) {
    return 'Noch $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Vorbereitung · noch $time';
  }

  @override
  String get notificationComplete => 'Sitzung beendet';

  @override
  String get notificationPaused => 'Pausiert';
}
