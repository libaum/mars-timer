// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s forsinkelse';
  }

  @override
  String get addPrepDelay => '+ forsinkelse';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'ikke lagre';

  @override
  String get save => 'lagre';

  @override
  String get clear => 'nullstill';

  @override
  String get statsEmptyTitle => 'ingen økter ennå';

  @override
  String get statsEmptyHint => 'klar for din første meditasjonsøkt?';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meditasjonsdager',
      one: 'meditasjonsdag',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minutter',
      one: 'minutt',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'siste 30 dager';

  @override
  String get notificationPreparing => 'Forbereder…';

  @override
  String notificationRemaining(String time) {
    return '$time igjen';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Forbereder · $time igjen';
  }

  @override
  String get notificationComplete => 'Økt fullført';

  @override
  String get notificationPaused => 'Satt på pause';
}
