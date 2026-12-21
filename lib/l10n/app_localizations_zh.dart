// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '响铃前延迟$seconds秒';
  }

  @override
  String get addPrepDelay => '+ 延迟';

  @override
  String get overtimeShort => '超时';

  @override
  String get minutesSuffix => '分钟';

  @override
  String get discard => '丢弃';

  @override
  String get save => '保存';

  @override
  String get clear => '重置';

  @override
  String get statsEmptyTitle => '暂无冥想记录';

  @override
  String get statsEmptyHint => '可以开始第一次冥想';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '冥想天数',
      one: '冥想天数',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '分钟',
      one: '分钟',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '最近30天';

  @override
  String get notificationPreparing => '准备中…';

  @override
  String notificationRemaining(String time) {
    return '剩余 $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return '准备中 · 剩余 $time';
  }

  @override
  String get notificationComplete => '冥想已结束';

  @override
  String get notificationPaused => '已暂停';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String prepDelay(int seconds) {
    return '開始前延遲$seconds秒';
  }

  @override
  String get addPrepDelay => '+ 開始前延遲';

  @override
  String get overtimeShort => '超時';

  @override
  String get minutesSuffix => '分';

  @override
  String get discard => '捨棄';

  @override
  String get save => '儲存';

  @override
  String get clear => '重設';

  @override
  String get statsEmptyTitle => '尚無冥想紀錄';

  @override
  String get statsEmptyHint => '開始第一次冥想';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '冥想天數',
      one: '冥想天數',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '分鐘',
      one: '分鐘',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '最近 30 天';

  @override
  String get notificationPreparing => '準備中…';

  @override
  String notificationRemaining(String time) {
    return '剩餘 $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return '準備中 · 剩餘 $time';
  }

  @override
  String get notificationComplete => '冥想完成';

  @override
  String get notificationPaused => '暫停中';
}
