// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'затримка $seconds с';
  }

  @override
  String get addPrepDelay => '+ затримка';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'хв';

  @override
  String get discard => 'видалити';

  @override
  String get save => 'зберегти';

  @override
  String get clear => 'скинути';

  @override
  String get statsEmptyTitle => 'сеансів ще немає';

  @override
  String get statsEmptyHint => 'можна почати медитувати';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дня медитації',
      many: 'днів медитації',
      few: 'дні медитації',
      one: 'день медитації',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'хвилини',
      many: 'хвилин',
      few: 'хвилини',
      one: 'хвилина',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'за останні 30 днів';

  @override
  String get notificationPreparing => 'Підготовка…';

  @override
  String notificationRemaining(String time) {
    return 'Залишилося $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Підготовка · залишилося $time';
  }

  @override
  String get notificationComplete => 'Сеанс завершено';

  @override
  String get notificationPaused => 'На паузі';
}
