// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'odklad o $seconds s';
  }

  @override
  String get addPrepDelay => '+ odklad';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'zahodit';

  @override
  String get save => 'uložit';

  @override
  String get clear => 'vynulovat';

  @override
  String get statsEmptyTitle => 'zatím žádná sezení';

  @override
  String get statsEmptyHint => 'čas na první meditaci';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dní meditace',
      few: 'dny meditace',
      one: 'den meditace',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minut',
      few: 'minuty',
      one: 'minuta',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'posledních 30 dní';

  @override
  String get notificationPreparing => 'Příprava…';

  @override
  String notificationRemaining(String time) {
    return 'Zbývá $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Příprava · zbývá $time';
  }

  @override
  String get notificationComplete => 'Sezení dokončeno';

  @override
  String get notificationPaused => 'Pozastaveno';
}
