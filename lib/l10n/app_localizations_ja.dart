// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds秒の待ち時間';
  }

  @override
  String get addPrepDelay => '+ 待ち時間';

  @override
  String get overtimeShort => '超過';

  @override
  String get minutesSuffix => '分';

  @override
  String get discard => '破棄';

  @override
  String get save => '保存';

  @override
  String get clear => 'リセット';

  @override
  String get statsEmptyTitle => '瞑想の記録はまだありません';

  @override
  String get statsEmptyHint => '最初の瞑想を始めてみましょう';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '瞑想した日数',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '分',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '過去30日間';

  @override
  String get notificationPreparing => '準備中…';

  @override
  String notificationRemaining(String time) {
    return '残り $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return '準備中 · 残り $time';
  }

  @override
  String get notificationComplete => '瞑想終了';

  @override
  String get notificationPaused => '一時停止中';
}
