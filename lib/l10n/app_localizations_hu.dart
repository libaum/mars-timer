// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds mp szünet';
  }

  @override
  String get addPrepDelay => '+ szünet';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'perc';

  @override
  String get discard => 'elvetés';

  @override
  String get save => 'mentés';

  @override
  String get clear => 'visszaállítás';

  @override
  String get statsEmptyTitle => 'még nincs alkalom';

  @override
  String get statsEmptyHint => 'kezdődhet az első meditációd';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meditációs nap',
      one: 'meditációs nap',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'perc',
      one: 'perc',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'az elmúlt 30 nap';

  @override
  String get notificationPreparing => 'Felkészülés…';

  @override
  String notificationRemaining(String time) {
    return '$time van hátra';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Felkészülés · $time van hátra';
  }

  @override
  String get notificationComplete => 'Az alkalom véget ért';

  @override
  String get notificationPaused => 'Szüneteltetve';
}
