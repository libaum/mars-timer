// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '${seconds}s delay';
  }

  @override
  String get addPrepDelay => '+ delay';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'discard';

  @override
  String get save => 'save';

  @override
  String get clear => 'clear';

  @override
  String get statsEmptyTitle => 'no sessions yet';

  @override
  String get statsEmptyHint => 'start your first meditation';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days meditated',
      one: 'day meditated',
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
  String get statsLast30Days => 'last 30 days';

  @override
  String get notificationPreparing => 'Preparing…';

  @override
  String notificationRemaining(String time) {
    return '$time remaining';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Preparing · $time remaining';
  }

  @override
  String get notificationComplete => 'Session complete';

  @override
  String get notificationPaused => 'Paused';
}
