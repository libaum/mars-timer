// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'întârziere $seconds s';
  }

  @override
  String get addPrepDelay => '+ întârziere';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'renunțați';

  @override
  String get save => 'salvați';

  @override
  String get clear => 'resetați';

  @override
  String get statsEmptyTitle => 'nicio sesiune încă';

  @override
  String get statsEmptyHint => 'puteți începe prima meditație';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'zile cu meditație',
      few: 'zile cu meditație',
      one: 'zi cu meditație',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minute',
      few: 'minute',
      one: 'minut',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'ultimele 30 de zile';

  @override
  String get notificationPreparing => 'Pregătire…';

  @override
  String notificationRemaining(String time) {
    return 'Timp rămas: $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Pregătire · timp rămas: $time';
  }

  @override
  String get notificationComplete => 'Sesiune încheiată';

  @override
  String get notificationPaused => 'În pauză';
}
