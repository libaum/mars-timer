// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s vertraging';
  }

  @override
  String get addPrepDelay => '+ vertraging';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'niet opslaan';

  @override
  String get save => 'opslaan';

  @override
  String get clear => 'resetten';

  @override
  String get statsEmptyTitle => 'nog geen sessies';

  @override
  String get statsEmptyHint => 'tijd voor je eerste meditatie';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dagen gemediteerd',
      one: 'dag gemediteerd',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minuten',
      one: 'minuut',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'afgelopen 30 dagen';

  @override
  String get notificationPreparing => 'Voorbereiden…';

  @override
  String notificationRemaining(String time) {
    return 'Nog $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Voorbereiden · nog $time';
  }

  @override
  String get notificationComplete => 'Sessie afgerond';

  @override
  String get notificationPaused => 'Gepauzeerd';
}
