// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s alkuviive';
  }

  @override
  String get addPrepDelay => '+ alkuviive';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'hylkää';

  @override
  String get save => 'tallenna';

  @override
  String get clear => 'nollaa';

  @override
  String get statsEmptyTitle => 'ei vielä meditointikertoja';

  @override
  String get statsEmptyHint => 'ensimmäinen meditointikerta alkaa tästä';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meditoitua päivää',
      one: 'meditoitu päivä',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minuuttia',
      one: 'minuutti',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'viimeiset 30 päivää';

  @override
  String get notificationPreparing => 'Valmistellaan…';

  @override
  String notificationRemaining(String time) {
    return '$time jäljellä';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Valmistellaan · $time jäljellä';
  }

  @override
  String get notificationComplete => 'Meditointikerta päättynyt';

  @override
  String get notificationPaused => 'Tauolla';
}
