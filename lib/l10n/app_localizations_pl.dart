// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s opóźnienia';
  }

  @override
  String get addPrepDelay => '+ opóźnienie';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'odrzuć';

  @override
  String get save => 'zapisz';

  @override
  String get clear => 'wyzeruj';

  @override
  String get statsEmptyTitle => 'brak sesji';

  @override
  String get statsEmptyHint => 'czas na pierwszą medytację';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dni medytacji',
      many: 'dni medytacji',
      few: 'dni medytacji',
      one: 'dzień medytacji',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minuty',
      many: 'minut',
      few: 'minuty',
      one: 'minuta',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'ostatnie 30 dni';

  @override
  String get notificationPreparing => 'Przygotowanie…';

  @override
  String notificationRemaining(String time) {
    return 'Pozostało $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Przygotowanie · pozostało $time';
  }

  @override
  String get notificationComplete => 'Sesja zakończona';

  @override
  String get notificationPaused => 'Wstrzymano';
}
