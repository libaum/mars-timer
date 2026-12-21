// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'задержка $seconds с';
  }

  @override
  String get addPrepDelay => '+ задержка';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'мин';

  @override
  String get discard => 'удалить';

  @override
  String get save => 'сохранить';

  @override
  String get clear => 'сбросить';

  @override
  String get statsEmptyTitle => 'сеансов пока нет';

  @override
  String get statsEmptyHint => 'можно начать первую медитацию';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дней медитации',
      many: 'дней медитации',
      few: 'дня медитации',
      one: 'день медитации',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'минут',
      many: 'минут',
      few: 'минуты',
      one: 'минута',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'за последние 30 дней';

  @override
  String get notificationPreparing => 'Подготовка…';

  @override
  String notificationRemaining(String time) {
    return 'Осталось $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Подготовка · осталось $time';
  }

  @override
  String get notificationComplete => 'Сеанс завершён';

  @override
  String get notificationPaused => 'На паузе';
}
