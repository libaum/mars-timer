// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'pause på $seconds s';
  }

  @override
  String get addPrepDelay => '+ pause';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'kassér';

  @override
  String get save => 'gem';

  @override
  String get clear => 'ryd';

  @override
  String get statsEmptyTitle => 'ingen meditationer endnu';

  @override
  String get statsEmptyHint => 'tid til din første meditation';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meditationsdage',
      one: 'meditationsdag',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minutter',
      one: 'minut',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'seneste 30 dage';

  @override
  String get notificationPreparing => 'Forbereder…';

  @override
  String notificationRemaining(String time) {
    return '$time tilbage';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Forbereder · $time tilbage';
  }

  @override
  String get notificationComplete => 'Meditationen er slut';

  @override
  String get notificationPaused => 'Sat på pause';
}
