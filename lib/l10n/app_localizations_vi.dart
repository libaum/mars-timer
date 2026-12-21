// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'chờ $seconds giây';
  }

  @override
  String get addPrepDelay => '+ chờ';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'phút';

  @override
  String get discard => 'không lưu';

  @override
  String get save => 'lưu';

  @override
  String get clear => 'đặt lại';

  @override
  String get statsEmptyTitle => 'chưa có buổi thiền';

  @override
  String get statsEmptyHint => 'bắt đầu buổi thiền đầu tiên';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày thiền',
      one: 'ngày thiền',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'phút',
      one: 'phút',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '30 ngày qua';

  @override
  String get notificationPreparing => 'Đang chuẩn bị…';

  @override
  String notificationRemaining(String time) {
    return 'Còn $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Đang chuẩn bị · còn $time';
  }

  @override
  String get notificationComplete => 'Buổi thiền đã kết thúc';

  @override
  String get notificationPaused => 'Tạm dừng';
}
