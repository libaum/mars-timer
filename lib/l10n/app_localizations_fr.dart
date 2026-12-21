// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s de délai';
  }

  @override
  String get addPrepDelay => '+ délai';

  @override
  String get overtimeShort => 'TS';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'ignorer';

  @override
  String get save => 'enregistrer';

  @override
  String get clear => 'réinitialiser';

  @override
  String get statsEmptyTitle => 'pas encore de séance';

  @override
  String get statsEmptyHint => 'lancez votre première méditation';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours de méditation',
      one: 'jour de méditation',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minutes',
      one: 'minute',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '30 derniers jours';

  @override
  String get notificationPreparing => 'Préparation…';

  @override
  String notificationRemaining(String time) {
    return 'Temps restant : $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Préparation · temps restant : $time';
  }

  @override
  String get notificationComplete => 'Séance terminée';

  @override
  String get notificationPaused => 'En pause';
}
