// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s fördröjning';
  }

  @override
  String get addPrepDelay => '+ fördröjning';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'släng';

  @override
  String get save => 'spara';

  @override
  String get clear => 'återställ';

  @override
  String get statsEmptyTitle => 'inga pass ännu';

  @override
  String get statsEmptyHint => 'börja meditera';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meditationsdagar',
      one: 'meditationsdag',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minuter',
      one: 'minut',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'senaste 30 dagarna';

  @override
  String get notificationPreparing => 'Förbereder…';

  @override
  String notificationRemaining(String time) {
    return '$time kvar';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Förbereder · $time kvar';
  }

  @override
  String get notificationComplete => 'Passet är klart';

  @override
  String get notificationPaused => 'Pausad';
}
